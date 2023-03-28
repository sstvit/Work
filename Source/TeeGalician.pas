unit TeeGalician;
{$I TeeDefs.inc}

interface

uses
  Classes,
  {$IFDEF FMX}
  FMXTee.ProConstants
  {$ELSE}
  TeeProCo
  {$ENDIF};

Var TeeGalicianLanguage:TLanguageStrings=nil;

Procedure TeeSetGalician;
Procedure TeeCreateGalician;

implementation

uses
  SysUtils,
  {$IFDEF FMX}
  FMXTee.Constants, FMXTee.Languages.Translate
  {$ELSE}
  TeeConst, TeeTranslate
  {$ENDIF};

Procedure TeeGalicianConstants;
begin
  { TeeConst }
  TeeMsg_Copyright          :='© 1995-2021 por Steema Software';
  TeeMsg_LegendFirstValue   :='O нndice do primeiro valor da lenda debe ser> 0';
  TeeMsg_LegendColorWidth   :='Ancho da cor da lenda > 0%';
  TeeMsg_SeriesSetDataSource:='Non hai Grбfico pai para validar o Orixe de datos';
  TeeMsg_SeriesInvDataSource:='Orixe de datos non vбlido: %s';
  TeeMsg_AxisLogDateTime    :='Eixo Data/Hora non pode ser Logarнtmico';
  TeeMsg_AxisLogNotPositive :='Valores Min. e Max. do Eixo Logarнtmico deben ser >= 0';
  TeeMsg_AxisLabelSep       :='% Separaciуn de etiquetas debe ser > 0';
  TeeMsg_AxisIncrementNeg   :='Incremento do eixo debe ser >= 0';
  TeeMsg_AxisMinMax         :='Valor mнnimo do eixo debe ser <= Mнnimo';
  TeeMsg_AxisMaxMin         :='Valor mбximo de eixo debe ser >= Mнnimo';
  TeeMsg_AxisLogBase        :='Base do eixo logarнtmico debe ser >= 2';
  TeeMsg_MaxPointsPerPage   :='Nъmero de puntos por pбxina debe ser >= 0';
  TeeMsg_CircularSeries     :='Non se permiten referencias circulares de Series';

  TeeMsg_DefaultPercentOf   :='%s de %s';
  TeeMsg_DefaultPercentOf2  :='%s'+NewLine+'de %s';
  TeeMsg_DefPercentFormat   :='##0.## %';
  TeeMsg_DefValueFormat     :='#,##0.###';
  TeeMsg_DefLogValueFormat  :='#.0 "x10" E+0';
  TeeMsg_AxisTitle          :='Tнtulo Eixo';
  TeeMsg_AxisLabels         :='Etiquetas Eixo';
  TeeMsg_RefreshInterval    :='O Intervalo de refresco debe estar entre 0 e 60';
  TeeMsg_SeriesParentNoSelf :='ЎO Series.ParentChart non son eu!';
  TeeMsg_GalleryLine        :='Lнnea';
  TeeMsg_GalleryPoint       :='Punto';
  TeeMsg_GalleryArea        :='Area';
  TeeMsg_GalleryBar         :='Barra';
  TeeMsg_GalleryHorizBar    :='Barra Horiz.';
  TeeMsg_Stack              :='Apilado';
  TeeMsg_GalleryPie         :='Pastel';
  TeeMsg_GalleryCircled     :='Circular';
  TeeMsg_GalleryFastLine    :='Lнnea rбpida';
  TeeMsg_GalleryHorizLine   :='Lнnea Horiz.';

  TeeMsg_PieSample1         :='Coches';
  TeeMsg_PieSample2         :='Telйfonos';
  TeeMsg_PieSample3         :='Tablas';
  TeeMsg_PieSample4         :='Monitores';
  TeeMsg_PieSample5         :='Lбmparas';
  TeeMsg_PieSample6         :='Teclados';
  TeeMsg_PieSample7         :='Bicis';
  TeeMsg_PieSample8         :='Sillas';

  TeeMsg_GalleryLogoFont    :='Courier New';
  TeeMsg_Editing            :='Editando %s';

  TeeMsg_GalleryStandard    :='Estandard';
  TeeMsg_GalleryExtended    :='Extendidas';
  TeeMsg_GalleryFunctions   :='Funcions';

  TeeMsg_EditChart          :='E&ditar Grбfico...';
  TeeMsg_PrintPreview       :='&Previsualizar...';
  TeeMsg_ExportChart        :='E&xportar Grбfico...';
  TeeMsg_CustomAxes         :='Eixos Personalizados...';

  TeeMsg_InvalidEditorClass :='%s: Clase Editor non vбlida: %s';
  TeeMsg_MissingEditorClass :='%s: no ten cadro de ediciуn';

  TeeMsg_GalleryArrow       :='Flecha';

  TeeMsg_ExpFinish          :='&Finalizar';
  TeeMsg_ExpNext            :='&Seguinte >';

  TeeMsg_GalleryGantt       :='Gantt';

  TeeMsg_GanttSample1       :='Deseсo';
  TeeMsg_GanttSample2       :='Prototipo';
  TeeMsg_GanttSample3       :='Desenvolvemento';
  TeeMsg_GanttSample4       :='Ventas';
  TeeMsg_GanttSample5       :='Marketing';
  TeeMsg_GanttSample6       :='Testear';
  TeeMsg_GanttSample7       :='Manufac.';
  TeeMsg_GanttSample8       :='Debugando';
  TeeMsg_GanttSample9       :='Nova Versiуn';
  TeeMsg_GanttSample10      :='Finanzas';

  TeeMsg_ChangeSeriesTitle  :='Trocar Tнtulo das Series';
  TeeMsg_NewSeriesTitle     :='Novo Tнtulo da Serie:';
  TeeMsg_DateTime           :='Data/Hora';
  TeeMsg_TopAxis            :='Eixo superior';
  TeeMsg_BottomAxis         :='Eixo inferior';
  TeeMsg_LeftAxis           :='Eixo esquerdo';
  TeeMsg_RightAxis          :='Eixo dereito';

  TeeMsg_SureToDelete       :='їEliminar  %s?';
  TeeMsg_DateTimeFormat     :='For&mato Data/Hora:';
  TeeMsg_Default            :='Defecto';
  TeeMsg_ValuesFormat       :='For&mato Valores:';
  TeeMsg_Maximum            :='Mбximo';
  TeeMsg_Minimum            :='Mнnimo';
  TeeMsg_DesiredIncrement   :='Incremento Deseado %s';

  TeeMsg_IncorrectMaxMinValue:='Valor incorrecto. %s';
  TeeMsg_EnterDateTime      :='Introduzca [Nє de dнas] '+TeeMsg_HHNNSS;

  TeeMsg_SureToApply        :='їAplicar cambios?';
  TeeMsg_SelectedSeries     :='(Series Seleccionadas)';
  TeeMsg_RefreshData        :='&Refrescar datos';

  TeeMsg_DefaultFontSize    :={$IFDEF LINUX}'10'{$ELSE}'8'{$ENDIF};
  TeeMsg_DefaultEditorSize  :='419';
  TeeMsg_FunctionAdd        :='Sumar';
  TeeMsg_FunctionSubtract   :='Restar';
  TeeMsg_FunctionMultiply   :='Multiplicar';
  TeeMsg_FunctionDivide     :='Dividir';
  TeeMsg_FunctionHigh       :='Alto';
  TeeMsg_FunctionLow        :='Baixo';
  TeeMsg_FunctionAverage    :='Media';

  TeeMsg_GalleryShape       :='Forma';
  TeeMsg_GalleryBubble      :='Burbullas';
  TeeMsg_FunctionNone       :='Copiar';

  TeeMsg_None               :='(ningъn)';

  TeeMsg_PrivateDeclarations:='{ Declaracions privadas }';
  TeeMsg_PublicDeclarations :='{ Declaracions pъblicas }';

  TeeMsg_DefaultFontName    :=TeeMsg_DefaultEngFontName;

  TeeMsg_CheckPointerSize   :='Tamaсo do punteiro debe ser maior que cero';

  tcAdditional              :='Additional';
  tcDControls               :='Data Controls';
  tcQReport                 :='QReport';

  TeeMsg_About              :='&Sobre o TeeChart...';

  TeeMsg_DataSet            :='Tabla/consulta';
  TeeMsg_AskDataSet         :='&Tabla/consulta:';

  TeeMsg_SingleRecord       :='Rexistro ъnico';
  TeeMsg_AskDataSource      :='Orixe de &datos:';

  TeeMsg_Summary            :='Sumario';

  TeeMsg_FunctionPeriod     :='O periodo da funciуn debe ser >= 0';

  TeeMsg_TeeChartWizard     :='Asistente TeeChart';

  TeeMsg_ClearImage         :='Quita&r';
  TeeMsg_BrowseImage        :='&Abrir...';

  TeeMsg_WizardSureToClose  :='їEstб seguro de pechar o Asistente TeeChart?';
  TeeMsg_FieldNotFound      :='O campo %s non existe';

  TeeMsg_DepthAxis          :='Eixo Prof.';
  TeeMsg_PieOther           :='Outro';
  TeeMsg_ShapeGallery1      :='abc';
  TeeMsg_ShapeGallery2      :='123';
  TeeMsg_ValuesX            :='X';
  TeeMsg_ValuesY            :='Y';
  TeeMsg_ValuesPie          :='Pastel';
  TeeMsg_ValuesBar          :='Barra';
  TeeMsg_ValuesAngle        :='Angulo';
  TeeMsg_ValuesGanttStart   :='Comenzo';
  TeeMsg_ValuesGanttEnd     :='Fin';
  TeeMsg_ValuesGanttNextTask:='ProxTarea';
  TeeMsg_ValuesBubbleRadius :='Radio';
  TeeMsg_ValuesArrowEndX    :='Fin X';
  TeeMsg_ValuesArrowEndY    :='Fin Y';
  TeeMsg_Legend             :='Lenda';
  TeeMsg_Title              :='Tнtulo';
  TeeMsg_Foot               :='Pie';
  TeeMsg_Period             :='Periodo';
  TeeMsg_PeriodRange        :='Rango Periodo';
  TeeMsg_CalcPeriod         :='Calcular %s cada:';
  TeeMsg_SmallDotsPen       :='Puntitos';

  TeeMsg_InvalidTeeFile     :='Grбfico non vбlido en archivo *.'+TeeMsg_TeeExtension;
  TeeMsg_WrongTeeFileFormat :='Formato do archivo *.'+TeeMsg_TeeExtension+' incorrecto';
  TeeMsg_EmptyTeeFile       :='Archivo *.'+TeeMsg_TeeExtension+' valeiro';

  TeeMsg_ChartAxesCategoryName   := 'Eixos Grбfico';
  TeeMsg_ChartAxesCategoryDesc   := 'Propiedades e Eventos de Eixos';
  TeeMsg_ChartWallsCategoryName  := 'Paredes do Grбfico';
  TeeMsg_ChartWallsCategoryDesc  := 'Propiedades e Eventos da parede do grбfico';
  TeeMsg_ChartTitlesCategoryName := 'Tнtulos do Grбfico';
  TeeMsg_ChartTitlesCategoryDesc := 'Eventos e propiedades do tнtulo do grбfico';
  TeeMsg_Chart3DCategoryName     := 'Grбfico 3D';
  TeeMsg_Chart3DCategoryDesc     := 'Propiedades e eventos do grбfico 3D';

  TeeMsg_CustomAxesEditor       :='Personalizado ';
  TeeMsg_Series                 :='Series';
  TeeMsg_SeriesList             :='Series...';

  TeeMsg_PageOfPages            :='Pбxina %d de %d';
  TeeMsg_FileSize               :='%d bytes';

  TeeMsg_First  :='Primeiro';
  TeeMsg_Prior  :='Anterior';
  TeeMsg_Next   :='Seguinte';
  TeeMsg_Last   :='Ъltimo';
  TeeMsg_Insert :='Insertar';
  TeeMsg_Delete :='Eliminar';
  TeeMsg_Edit   :='Editar';
  TeeMsg_Post   :='Gardar';
  TeeMsg_Cancel :='Cancelar';

  TeeMsg_All    :='(todas)'; {las series}
  TeeMsg_Index  :='Indice';
  TeeMsg_Text   :='Texto';

  TeeMsg_AsBMP        :='como &Bitmap';
  TeeMsg_BMPFilter    :='Bitmaps (*.bmp)|*.bmp';
  TeeMsg_AsEMF        :='como &Metafile';
  TeeMsg_EMFFilter    :='Metafiles mellorados (*.emf)|*.emf|Metafiles (*.wmf)|*.wmf';
  TeeMsg_ExportPanelNotSet := 'A propiedade Panel non estб asignada.';

  TeeMsg_Normal    :='Normal';
  TeeMsg_NoBorder  :='Sin Borde';
  TeeMsg_Dotted    :='Puntos';
  TeeMsg_Colors    :='Cores';
  TeeMsg_Filled    :='Recheo';
  TeeMsg_Marks     :='Marcas';
  TeeMsg_Stairs    :='Escaleiras';
  TeeMsg_Points    :='Puntos';
  TeeMsg_Height    :='Altura';
  TeeMsg_Hollow    :='Hueco';
  TeeMsg_Point2D   :='Punto 2D';
  TeeMsg_Triangle  :='Triбngulos';
  TeeMsg_Star      :='Estrela';
  TeeMsg_Circle    :='Circulo';
  TeeMsg_DownTri   :='Tri. Baixo';
  TeeMsg_Cross     :='Cruz';
  TeeMsg_Diamond   :='Diamante';
  TeeMsg_NoLines   :='Sin lнneas';
  TeeMsg_Stack100  :='Apilado 100%';
  TeeMsg_Pyramid   :='Pirбmide';
  TeeMsg_Ellipse   :='Elipse';
  TeeMsg_InvPyramid:='Pirбmide Inv.';
  TeeMsg_Sides     :='Caras';
  TeeMsg_SideAll   :='Todas as caras';
  TeeMsg_Patterns  :='Patrones';
  TeeMsg_Exploded  :='Expandido';
  TeeMsg_Shadow    :='Sombra';
  TeeMsg_SemiPie   :='Semi Tarta';
  TeeMsg_Rectangle :='Rectбngulo';
  TeeMsg_VertLine  :='Lнn.Vert.';
  TeeMsg_HorizLine :='Lнn.Horiz.';
  TeeMsg_Line      :='Lнnea';
  TeeMsg_Cube      :='Cubo';
  TeeMsg_DiagCross :='Aspa';

  TeeMsg_CanNotFindTempPath    :='Non se pode localizar a carpeta Temp';
  TeeMsg_CanNotCreateTempChart :='Non se pode crear archivo Temp';
  TeeMsg_CanNotEmailChart      :='Non se pode enviar Grбfico por correo elec. Error Mapi: %d';

  TeeMsg_SeriesDelete :='Borrar Series: Indice de Series fora dos lнmites %d (0 a %d).';

  TeeMsg_AskLanguage  :='&Linguaxe...';

  { TeeProCo }
  TeeMsg_GalleryPolar       :='Polar';
  TeeMsg_GalleryCandle      :='Vela';
  TeeMsg_GalleryVolume      :='Volumen';
  TeeMsg_GallerySurface     :='Superfнcie';
  TeeMsg_GalleryContour     :='Contorno';
  TeeMsg_GalleryBezier      :='Bezier';
  TeeMsg_GalleryPoint3D     :='Puntos 3D';
  TeeMsg_GalleryRadar       :='Radar';
  TeeMsg_GalleryDonut       :='Donut';
  TeeMsg_GalleryCursor      :='Cursor';
  TeeMsg_GalleryBar3D       :='Barras 3D';
  TeeMsg_GalleryBigCandle   :='Vela Grande';
  TeeMsg_GalleryLinePoint   :='Punto Lнnea';
  TeeMsg_GalleryHistogram   :='Histograma';
  TeeMsg_GalleryWaterFall   :='Caida de Auga';
  TeeMsg_GalleryWindRose    :='Rosa dos Ventos';
  TeeMsg_GalleryClock       :='Reloxo';
  TeeMsg_GalleryColorGrid   :='Rella de Cor';
  TeeMsg_GalleryBoxPlot     :='Esquema Vertical';
  TeeMsg_GalleryHorizBoxPlot:='Esquema Horizontal';
  TeeMsg_GalleryBarJoin     :='Union de Barras';
  TeeMsg_GallerySmith       :='Smith';
  TeeMsg_GalleryPyramid     :='Pirбmide';
  TeeMsg_GalleryMap         :='Mapa';

  TeeMsg_PolyDegreeRange     :='O grado polinomial debe estar entre 1 e 20';
  TeeMsg_AnswerVectorIndex   :='O нndice da matriz de vectores debe estar entre 1 e %d';
  TeeMsg_FittingError        :='Non й posible calcular a axuste';
  TeeMsg_PeriodRange         :='O periodo debe ser >= 0';
  TeeMsg_ExpAverageWeight    :='Peso de Promedio Exp. debe estar entre 0 e 1';
  TeeMsg_GalleryErrorBar     :='Barras de Error';
  TeeMsg_GalleryError        :='Error';
  TeeMsg_GalleryHighLow      :='Alto-Baixo';
  TeeMsg_FunctionMomentum    :='Momento';
  TeeMsg_FunctionMomentumDiv :='Mom. Divisiуn';
  TeeMsg_FunctionExpAverage  :='Promedio Exp.';
  TeeMsg_FunctionMovingAverage:='Media Mуbil';
  TeeMsg_FunctionExpMovAve   :='Media Mуbil Exp.';
  TeeMsg_FunctionRSI         :='R.S.I.';
  TeeMsg_FunctionCurveFitting:='Axuste б Curva';
  TeeMsg_FunctionTrend       :='Tendencia';
  TeeMsg_FunctionExpTrend    :='Tendencia Exp.';
  TeeMsg_FunctionLogTrend    :='Tendencia Logarнtm.';
  TeeMsg_FunctionCumulative  :='Acumular';
  TeeMsg_FunctionStdDeviation:='Desviaciуn Estand.';
  TeeMsg_FunctionBollinger   :='Bollinger';
  TeeMsg_FunctionRMS         :='Raiz Media Cuad.';
  TeeMsg_FunctionMACD        :='MACD';
  TeeMsg_FunctionStochastic  :='Estocбstico';
  TeeMsg_FunctionADX         :='ADX';

  TeeMsg_FunctionCount       :='Contar';
  TeeMsg_LoadChart           :='Abrir TeeChart...';
  TeeMsg_SaveChart           :='Gardar TeeChart...';
  TeeMsg_TeeFiles            :='Archivos TeeChart Pro';

  TeeMsg_GallerySamples      :='Outras';
  TeeMsg_GalleryStats        :='Estadнsticas';

  TeeMsg_CannotFindEditor    :='Non podo localizar o formulario %s';

  TeeMsg_CannotLoadChartFromURL:='Cуdigo de error: %d descargando grбfico da Web: %s';
  TeeMsg_CannotLoadSeriesDataFromURL:='Cуdigo de error: %d descargando datos de series da Web: %s';

  TeeMsg_Test                :='Test...';

  TeeMsg_ValuesDate          :='Data';
  TeeMsg_ValuesOpen          :='Apertura';
  TeeMsg_ValuesHigh          :='Alto';
  TeeMsg_ValuesLow           :='Baixo';
  TeeMsg_ValuesClose         :='Peche';
  TeeMsg_ValuesOffset        :='Desplazar';
  TeeMsg_ValuesStdError      :='Error Est.';

  TeeMsg_Grid3D              :='Rella3D';

  TeeMsg_LowBezierPoints     :='O Nъmero de puntos Bezier debe ser > 1';

  { TeeCommander component... }

  TeeCommanMsg_Normal   :='Normal';
  TeeCommanMsg_Edit     :='Editar';
  TeeCommanMsg_Print    :='Imprimir';
  TeeCommanMsg_Copy     :='Copiar';
  TeeCommanMsg_Save     :='Gardar';
  TeeCommanMsg_3D       :='3D';

  TeeCommanMsg_Rotating :='Rotaciуn: %d° Elevaciуn: %d°';
  TeeCommanMsg_Rotate   :='Rotar';

  TeeCommanMsg_Moving   :='Desp.Horiz.: %d Desp.Vert.: %d';
  TeeCommanMsg_Move     :='Mover';

  TeeCommanMsg_Zooming  :='Ampliar: %d %%';
  TeeCommanMsg_Zoom     :='Ampliar';

  TeeCommanMsg_Depthing :='3D: %d %%';
  TeeCommanMsg_Depth    :='Profondidade';

  TeeCommanMsg_Chart    :='Chart';
  TeeCommanMsg_Panel    :='Panel';

  TeeCommanMsg_RotateLabel:='Arrastrar %s para Rotar';
  TeeCommanMsg_MoveLabel  :='Arrastrar %s para Mover';
  TeeCommanMsg_ZoomLabel  :='Arrastrar %s para Zoom';
  TeeCommanMsg_DepthLabel :='Arrastrar %s para Profundidad 3D';

  TeeCommanMsg_NormalLabel:='Arrastrar botуn esq. para ampliar, der. para desplazar';
  TeeCommanMsg_NormalPieLabel:='Arrastrar Porciуn do Pastel para expandir.';

  TeeCommanMsg_PieExploding := 'Porciуn: %d Expandida: %d %%';

  TeeMsg_TriSurfaceLess:='O Nъmero de puntos debe ser >= 4';
  TeeMsg_TriSurfaceAllColinear:='Todos os puntos estan alineados.';
  TeeMsg_TriSurfaceSimilar:='Puntos similares - non se poden calcular triбngulos.';
  TeeMsg_GalleryTriSurface:='Sup. Triбng.';

  TeeMsg_AllSeries := 'Todas as Series';
  TeeMsg_Edit      := 'Editar';

  TeeMsg_GalleryFinancial    :='Financieiras';

  TeeMsg_CursorTool    :='Cursor';
  TeeMsg_DragMarksTool :='Arrastrar Marcas';
  TeeMsg_AxisArrowTool :='Flechas en Eixos';
  TeeMsg_DrawLineTool  :='Debuxar Lнneas';
  TeeMsg_NearestTool   :='Punto mбis cercano';
  TeeMsg_ColorBandTool :='Bandas de cor';
  TeeMsg_ColorLineTool :='Lнneas de cor';
  TeeMsg_RotateTool    :='Rotar';
  TeeMsg_ImageTool     :='Imaxe';
  TeeMsg_MarksTipTool  :='Marcas';
  TeeMsg_AnnotationTool:='Anotaciуn';

  TeeMsg_CantDeleteAncestor  :='Non podo eliminar o componente heredado. (Ancestor)';

  TeeMsg_Load            :='Cargar...';
  TeeMsg_NoSeriesSelected:='Non hai Series seleccionadas';

  { TeeChart Actions }
  TeeMsg_CategoryChartActions  :='Chart';
  TeeMsg_CategorySeriesActions :='Chart Series';

  TeeMsg_Action3D               :='&3D';
  TeeMsg_Action3DHint           :='Intercambiar 2D / 3D';
  TeeMsg_ActionSeriesActive     :='&Activo';
  TeeMsg_ActionSeriesActiveHint :='Mostrar / Ocultar Series';
  TeeMsg_ActionEditHint         :='Editar Grбfico';
  TeeMsg_ActionEdit             :='&Editar...';
  TeeMsg_ActionCopyHint         :='Copiar o portapapeles';
  TeeMsg_ActionCopy             :='&Copiar';
  TeeMsg_ActionPrintHint        :='Previsualizaciуn do grбfico';
  TeeMsg_ActionPrint            :='&Imprimir...';
  TeeMsg_ActionAxesHint         :='Mostrar / Ocultar Eixos';
  TeeMsg_ActionAxes             :='&Eixos';
  TeeMsg_ActionGridsHint        :='Mostrar / Ocultar rella';
  TeeMsg_ActionGrids            :='&Rejillas';
  TeeMsg_ActionLegendHint       :='Mostrar / Ocultar lenda';
  TeeMsg_ActionLegend           :='&Lenda';
  TeeMsg_ActionSeriesEditHint   :='Editar Series';
  TeeMsg_ActionSeriesMarksHint  :='Mostrar / Ocultar marcas de series';
  TeeMsg_ActionSeriesMarks      :='&Marcas';
  TeeMsg_ActionSaveHint         :='Gardar Grбfico';
  TeeMsg_ActionSave             :='&Gardar...';

  TeeMsg_CandleBar              :='Barras';
  TeeMsg_CandleNoOpen           :='Sen Apertura';
  TeeMsg_CandleNoClose          :='Sen Peche';
  TeeMsg_NoLines                :='Sen Lнneas';
  TeeMsg_NoHigh                 :='Sen valor Alto';
  TeeMsg_NoLow                  :='Sen valor Baixo';
  TeeMsg_ColorRange             :='Rango de Cor';
  TeeMsg_WireFrame              :='Alambres';
  TeeMsg_DotFrame               :='Puntos';
  TeeMsg_Positions              :='Posicions';
  TeeMsg_NoGrid                 :='Sen rella';
  TeeMsg_NoPoint                :='Sen punto';
  TeeMsg_NoLine                 :='Sen lнnea';
  TeeMsg_Labels                 :='Etiquetas';
  TeeMsg_NoCircle               :='Sen circulo';
  TeeMsg_Lines                  :='Lнneas';
  TeeMsg_Border                 :='Borde';

  TeeMsg_SmithResistance      :='Resistencia';
  TeeMsg_SmithReactance       :='Reactancia';

  TeeMsg_Column  :='Columna';

  TeeMsg_Separator            :='Separador';
  TeeMsg_FunnelSegment        :='Segmento ';
  TeeMsg_FunnelSeries         :='Funil';
  TeeMsg_FunnelPercent        :='0.00 %';
  TeeMsg_FunnelExceed         :='Rebasar cuota';
  TeeMsg_FunnelWithin         :=' entre cuota';
  TeeMsg_FunnelBelow          :=' o debaixo da cuota';
  TeeMsg_CalendarSeries       :='Calendario';
  TeeMsg_DeltaPointSeries     :='Tendencias';
  TeeMsg_ImagePointSeries     :='Imaxe Punto';
  TeeMsg_ImageBarSeries       :='Imaxe Barra';
  TeeMsg_SeriesTextFieldZero  :='SeriesText: O campo debe ser maior que cero.';

  TeeMsg_AsJPEG        :='como &JPEG';
  TeeMsg_JPEGFilter    :='Archivos JPEG (*.jpg)|*.jpg';
  TeeMsg_AsGIF         :='como &GIF';
  TeeMsg_GIFFilter     :='Archivos GIF (*.gif)|*.gif';
  TeeMsg_AsPNG         :='como &PNG';
  TeeMsg_PNGFilter     :='Archivos PNG (*.png)|*.png';
  TeeMsg_AsPCX         :='como PC&X';
  TeeMsg_PCXFilter     :='Archivos PCX (*.pcx)|*.pcx';
  TeeMsg_AsVML         :='como &VML (HTM)';
  TeeMsg_VMLFilter     :='Archivos VML (*.htm)|*.htm';

  TeeMsg_Origin               := 'Orixe';
  TeeMsg_Transparency         := 'Transparencia';
  TeeMsg_Box                  := 'Caixa';
  TeeMsg_ExtrOut              := 'ExtrOut';
  TeeMsg_MildOut              := 'MildOut';
  TeeMsg_PageNumber           := 'Nъm Pбxina';
  TeeMsg_TextFile             := 'Archivos Texto';

  TeeMsg_Gradient             :='Gradiente';
  TeeMsg_WantToSave           :='їDesea gardar %s?';

  TeeMsg_Property             :='Propiedad';
  TeeMsg_Value                :='Valor';
  TeeMsg_Yes                  :='Sн';
  TeeMsg_No                   :='No';
  TeeMsg_Image                :='(imagen)';

  TeeMsg_DragPoint            := 'Arrastrar Puntos';
  TeeMsg_OpportunityValues    := 'OpportunityValues';
  TeeMsg_QuoteValues          := 'QuoteValues';

  TeeMsg_View2D               :='2D';
  TeeMsg_Outline              :='Perfнl';

  TeeMsg_Stop                 :='Parar';
  TeeMsg_Execute              :='Executar !';
  TeeMsg_Themes               :='Temas';
  TeeMsg_LightTool            :='Iluminaciуn 2D';
  TeeMsg_Current              :='Actual';
  TeeMsg_FunctionCorrelation  :='Correlaciуn';
  TeeMsg_FunctionVariance     :='Varianza';
  TeeMsg_GalleryBubble3D      :='Burbuxa 3D';
  TeeMsg_GalleryHorizHistogram:='Horizontal'#13'Histograma';
  TeeMsg_FunctionPerimeter    :='Perнmetro';
  TeeMsg_SurfaceNearestTool   :='Superfнcie mais cercana';
  TeeMsg_AxisScrollTool       :='Scroll do eixo';
  TeeMsg_RectangleTool        :='Rectбngulo';
  TeeMsg_GalleryPolarBar      :='Barra Polar';
  TeeMsg_AsWapBitmap          :='Bitmap WAP';
  TeeMsg_WapBMPFilter         :='Bitmaps WAP (*.wbmp)|*.wbmp';
  TeeMsg_ClipSeries           :='Clip Series';
  TeeMsg_SeriesBandTool       :='Series de Bandas';

  TeeMsg_AntiAlias            :='Suavizado';
end;

Procedure TeeCreateGalician;
begin
  if not Assigned(TeeGalicianLanguage) then
  begin
    TeeGalicianLanguage:=TLanguageStrings.Create;
    TeeGalicianLanguage.Text:=

'LABELS=Textos'+NewLine+
'DATASET=Tabla'+NewLine+
'ALL RIGHTS RESERVED.=Todos os Dereitos Reservados.'+NewLine+
'APPLY=Aplicar'+NewLine+
'CLOSE=Pechar'+NewLine+
'OK=Aceptar'+NewLine+
'OPTIONS=Opcions'+NewLine+
'FORMAT=Formato'+NewLine+
'TEXT=Texto'+NewLine+
'GRADIENT=Gradiente'+NewLine+
'SHADOW=Sombra'+NewLine+
'POSITION=Posiciуn'+NewLine+
'LEFT=Esquerda'+NewLine+
'TOP=Arriba'+NewLine+
'CUSTOM=Person.'+NewLine+
'PEN=Lбpiz'+NewLine+
'PATTERN=Trama'+NewLine+
'SIZE=Tamaсo'+NewLine+
'BEVEL=Marco'+NewLine+
'INVERTED=Invertido'+NewLine+
'INVERTED SCROLL=Desplaz. Invertido'+NewLine+
'BORDER=Borde'+NewLine+
'ORIGIN=Orixe'+NewLine+
'USE ORIGIN=Usar Orixe'+NewLine+
'AREA LINES=Lнneas Area'+NewLine+
'AREA=Area'+NewLine+
'COLOR=Cor'+NewLine+
'SERIES=Series'+NewLine+
'SUM=Suma'+NewLine+
'DAY=Dia'+NewLine+
'QUARTER=Trimestre'+NewLine+
'(MAX)=(max)'+NewLine+
'(MIN)=(min)'+NewLine+
'VISIBLE=Visible'+NewLine+
'CURSOR=Cursor'+NewLine+
'GLOBAL=Global'+NewLine+
'X=X'+NewLine+
'Y=Y'+NewLine+
'Z=Z'+NewLine+
'3D=3D'+NewLine+
'HORIZ. LINE=Lнnea Horiz.'+NewLine+
'LABEL AND PERCENT=Etiqueta e Porcentaxe'+NewLine+
'LABEL AND VALUE=Etiqueta e Valor'+NewLine+
'LABEL AND PERCENT TOTAL=Etiqueta Porc. Total'+NewLine+
'PERCENT TOTAL=Total Porcentaxe'+NewLine+
'MSEC.=msec.'+NewLine+
'SUBTRACT=Restar'+NewLine+
'MULTIPLY=Multiplicar'+NewLine+
'DIVIDE=Dividir'+NewLine+
'STAIRS=Escaleiras'+NewLine+
'MOMENTUM=Momento'+NewLine+
'AVERAGE=Media'+NewLine+
'XML=XML'+NewLine+
'HTML TABLE=Tabla HTML'+NewLine+
'EXCEL=Excel'+NewLine+
'NONE=Ningun'+NewLine+
'(NONE)=Ningunha'+NewLine+
'WIDTH=Ancho'+NewLine+
'HEIGHT=Alto'+NewLine+
'COLOR EACH=Corea Cada'+NewLine+
'STACK=Apilar'+NewLine+
'STACKED=Apilado'+NewLine+
'STACKED 100%=Apilado 100%'+NewLine+
'AXIS=Eixo'+NewLine+
'LENGTH=Lonxitude'+NewLine+
'CANCEL=Cancelar'+NewLine+
'SCROLL=Desplazamento'+NewLine+
'INCREMENT=Incremento'+NewLine+
'VALUE=Valor'+NewLine+
'STYLE=Estilo'+NewLine+
'JOIN=Uniуn'+NewLine+
'AXIS INCREMENT=Incremento do Eixo'+NewLine+
'AXIS MAXIMUM AND MINIMUM=Mбximo e Mнnimo do Eixo'+NewLine+
'% BAR WIDTH=Ancho Barra %'+NewLine+
'% BAR OFFSET=Desplaz. Barra %'+NewLine+
'BAR SIDE MARGINS=Marxes Laterais'+NewLine+
'AUTO MARK POSITION=Posiciуn Marcas Auto.'+NewLine+
'DARK BAR 3D SIDES=Lados Barra Oscuros'+NewLine+
'MONOCHROME=Monocromo'+NewLine+
'COLORS=Cores'+NewLine+
'DEFAULT=Defecto'+NewLine+
'MEDIAN=Mediana'+NewLine+
'IMAGE=Imaxe'+NewLine+
'DAYS=Dias'+NewLine+
'WEEKDAYS=Laborables'+NewLine+
'TODAY=Hoxe'+NewLine+
'SUNDAY=Domingo'+NewLine+
'MONTHS=Meses'+NewLine+
'LINES=Lнneas'+NewLine+
'UPPERCASE=Maiъsculas'+NewLine+
'STICK=Candle'+NewLine+
'CANDLE WIDTH=Ancho Candle'+NewLine+
'BAR=Barra'+NewLine+
'OPEN CLOSE=Aper. Cierre'+NewLine+
'DRAW 3D=Debuxar 3D'+NewLine+
'DARK 3D=Escuro 3D'+NewLine+
'SHOW OPEN=Ver Apertura'+NewLine+
'SHOW CLOSE=Ver Peche'+NewLine+
'UP CLOSE=Pechar Arriba'+NewLine+
'DOWN CLOSE=Pechar Abaixo'+NewLine+
'CIRCLED=Circular'+NewLine+
'CIRCLE=Cнrculo'+NewLine+
'3 DIMENSIONS=3 Dimensions'+NewLine+
'ROTATION=Rotaciуn'+NewLine+
'RADIUS=Radios'+NewLine+
'HOURS=Horas'+NewLine+
'HOUR=Hora'+NewLine+
'MINUTES=Minutos'+NewLine+
'SECONDS=Segundos'+NewLine+
'FONT=Fuente'+NewLine+
'INSIDE=Interior'+NewLine+
'ROTATED=Rotar'+NewLine+
'ROMAN=Romanos'+NewLine+
'TRANSPARENCY=Transparencia'+NewLine+
'DRAW BEHIND=Debuxar Detrбs'+NewLine+
'RANGE=Rango'+NewLine+
'PALETTE=Paleta'+NewLine+
'STEPS=Pasos'+NewLine+
'GRID=Rella'+NewLine+
'GRID SIZE=Tamaсo da Rella'+NewLine+
'ALLOW DRAG=Permite arrastrar'+NewLine+
'AUTOMATIC=Automбtico'+NewLine+
'LEVEL=Nivel'+NewLine+
'LEVELS POSITION=Posiciуn Niveles'+NewLine+
'SNAP=Axustar'+NewLine+
'FOLLOW MOUSE=Seguir Ratуn'+NewLine+
'TRANSPARENT=Transparente'+NewLine+
'ROUND FRAME=Marco Redondo'+NewLine+
'FRAME=Marco'+NewLine+
'START=Inicio'+NewLine+
'END=Final'+NewLine+
'MIDDLE=Medio'+NewLine+
'NO MIDDLE=Sen Medio'+NewLine+
'DIRECTION=Direcciуn'+NewLine+
'DATASOURCE=Orixe de Datos'+NewLine+
'AVAILABLE=Disponibles'+NewLine+
'SELECTED=Seleccionados'+NewLine+
'CALC=Calcular'+NewLine+
'GROUP BY=Agrupar por'+NewLine+
'OF=de'+NewLine+
'HOLE %=Buraco %'+NewLine+
'RESET POSITIONS=Posicions defecto'+NewLine+
'MOUSE BUTTON=Botуn Ratуn'+NewLine+
'ENABLE DRAWING=Permite Debuxar'+NewLine+
'ENABLE SELECT=Permite Seleccionar'+NewLine+
'ORTHOGONAL=Ortogonal'+NewLine+
'ANGLE=Angulo'+NewLine+
'ZOOM TEXT=Amplia Textos'+NewLine+
'PERSPECTIVE=Perspectiva'+NewLine+
'ZOOM=Ampliar'+NewLine+
'ELEVATION=Elevaciуn'+NewLine+
'BEHIND=Detrбs'+NewLine+
'AXES=Eixos'+NewLine+
'SCALES=Escalas'+NewLine+
'TITLE=Tнtulo'+NewLine+
'TICKS=Marcas'+NewLine+
'MINOR=Menores'+NewLine+
'CENTERED=Centrado'+NewLine+
'CENTER=Centro'+NewLine+
'PATTERN COLOR EDITOR=Editor de Trama'+NewLine+
'START VALUE=Valor Inicial'+NewLine+
'END VALUE=Valor Final'+NewLine+
'COLOR MODE=Modo de Cor'+NewLine+
'LINE MODE=Modo da Lнnea'+NewLine+
'HEIGHT 3D=Alto 3D'+NewLine+
'OUTLINE=Borde'+NewLine+
'PRINT PREVIEW=Imprimir'+NewLine+
'ANIMATED=Animado'+NewLine+
'ALLOW=Permitir'+NewLine+
'DASH=Lнneas'+NewLine+
'DOT=Puntos'+NewLine+
'DASH DOT DOT=Lнnea Punto Punto'+NewLine+
'PALE=Suave'+NewLine+
'STRONG=Forte'+NewLine+
'WIDTH UNITS=Unidades'+NewLine+
'FOOT=Pie'+NewLine+
'SUBFOOT=Sub Pie'+NewLine+
'SUBTITLE=Subtнtulo'+NewLine+
'LEGEND=Lenda'+NewLine+
'COLON=Dous puntos'+NewLine+
'AXIS ORIGIN=Orixe Eixo'+NewLine+
'UNITS=Unidades'+NewLine+
'PYRAMID=Pirбmide'+NewLine+
'DIAMOND=Diamante'+NewLine+
'CUBE=Cubo'+NewLine+
'TRIANGLE=Triбngulo'+NewLine+
'STAR=Estrela'+NewLine+
'SQUARE=Cadrado'+NewLine+
'DOWN TRIANGLE=Triбngulo Invert.'+NewLine+
'SMALL DOT=Puntito'+NewLine+
'LOAD=Cargar'+NewLine+
'FILE=Archivo'+NewLine+
'RECTANGLE=Rectбngulo'+NewLine+
'HEADER=Cabecera'+NewLine+
'CLEAR=Borrar'+NewLine+
'ONE HOUR=Unha Hora'+NewLine+
'ONE YEAR=Un Ano'+NewLine+
'ELLIPSE=Elipse'+NewLine+
'CONE=Cono'+NewLine+
'ARROW=Flecha'+NewLine+
'CYLLINDER=Cilindro'+NewLine+
'TIME=Hora'+NewLine+
'BRUSH=Trama'+NewLine+
'LINE=Lнnea'+NewLine+
'VERTICAL LINE=Lнnea Vertical'+NewLine+
'AXIS ARROWS=Flechas en Eixos'+NewLine+
'MARK TIPS=Suxerencias'+NewLine+
'DASH DOT=Lнnea Punto'+NewLine+
'COLOR BAND=Bandas de Cor'+NewLine+
'COLOR LINE=Linea de Cor'+NewLine+
'INVERT. TRIANGLE=Triбngulo Invert.'+NewLine+
'INVERT. PYRAMID=Pirбmide Invert.'+NewLine+
'INVERTED PYRAMID=Pirбmide Invert.'+NewLine+
'SERIES DATASOURCE TEXT EDITOR=Editor de Orixe de Datos de Texto'+NewLine+
'SOLID=Sуlido'+NewLine+
'WIREFRAME=Alambres'+NewLine+
'DOTFRAME=Puntos'+NewLine+
'SIDE BRUSH=Trama Lateral'+NewLine+
'SIDE=Al lado'+NewLine+
'SIDE ALL=Lateral'+NewLine+
'ROTATE=Rotar'+NewLine+
'SMOOTH PALETTE=Paleta suavizada'+NewLine+
'CHART TOOLS GALLERY=Galerнa de Ferramentas'+NewLine+
'ADD=Aсadir'+NewLine+
'BORDER EDITOR=Editor de Borde'+NewLine+
'DRAWING MODE=Modo de Debuxo'+NewLine+
'CLOSE CIRCLE=Pechar Cнrculo'+NewLine+
'PICTURE=Imaxe'+NewLine+
'NATIVE=Nativo'+NewLine+
'DATA=Datos'+NewLine+
'KEEP ASPECT RATIO=Manter proporciуn'+NewLine+
'COPY=Copiar'+NewLine+
'SAVE=Guardar'+NewLine+
'SEND=Enviar'+NewLine+
'INCLUDE SERIES DATA=Incluir Datos de Series'+NewLine+
'FILE SIZE=Tamaсo do Archivo'+NewLine+
'INCLUDE=Incluir'+NewLine+
'POINT INDEX=Indice de Puntos'+NewLine+
'POINT LABELS=Etiquetas de Puntos'+NewLine+
'DELIMITER=Delimitador'+NewLine+
'DEPTH=Profund.'+NewLine+
'COMPRESSION LEVEL=Nivel Compresiуn'+NewLine+
'COMPRESSION=Compresiуn'+NewLine+
'PATTERNS=Tramas'+NewLine+
'LABEL=Etiqueta'+NewLine+
'GROUP SLICES=Agrupar porciones'+NewLine+
'EXPLODE BIGGEST=Separar Porciуn'+NewLine+
'TOTAL ANGLE=Angulo Total'+NewLine+
'HORIZ. SIZE=Tamaсo Horiz.'+NewLine+
'VERT. SIZE=Tamaсo Vert.'+NewLine+
'SHAPES=Formas'+NewLine+
'INFLATE MARGINS=Ampliar Marxes'+NewLine+
'QUALITY=Calidade'+NewLine+
'SPEED=Velocidade'+NewLine+
'% QUALITY=% Calidade'+NewLine+
'GRAY SCALE=Escala de Grises'+NewLine+
'PERFORMANCE=Mellor'+NewLine+
'BROWSE=Seleccionar'+NewLine+
'TILED=Mosaico'+NewLine+
'HIGH=Alto'+NewLine+
'LOW=Baixo'+NewLine+
'DATABASE CHART=Grбfico con Base de Datos'+NewLine+
'NON DATABASE CHART=Grбfico sen Base de Datos'+NewLine+
'HELP=Ayuda'+NewLine+
'NEXT >=Seguinte >'+NewLine+
'< BACK=< Anterior'+NewLine+
'TEECHART WIZARD=Asistente de TeeChart'+NewLine+
'PERCENT=Porcentual'+NewLine+
'PIXELS=Pixels'+NewLine+
'ERROR WIDTH=Ancho Error'+NewLine+
'ENHANCED=Mellorado'+NewLine+
'VISIBLE WALLS=Ver Paredes'+NewLine+
'ACTIVE=Activo'+NewLine+
'DELETE=Borrar'+NewLine+
'ALIGNMENT=Alineaciуn'+NewLine+
'ADJUST FRAME=Axustar Marco'+NewLine+
'HORIZONTAL=Horizontal'+NewLine+
'VERTICAL=Vertical'+NewLine+
'VERTICAL POSITION=Posiciуn Vertical'+NewLine+
'NUMBER=Nъmero'+NewLine+
'LEVELS=Niveles'+NewLine+
'OVERLAP=Sobreponer'+NewLine+
'STACK 100%=Apilar 100%'+NewLine+
'MOVE=Mover'+NewLine+
'CLICK=Clic'+NewLine+
'DELAY=Retraso'+NewLine+
'DRAW LINE=Debuxar Lнnea'+NewLine+
'FUNCTIONS=Funcions'+NewLine+
'SOURCE SERIES=Series Orixe'+NewLine+
'ABOVE=Arriba'+NewLine+
'BELOW=Abaixo'+NewLine+
'Dif. Limit=Lнmite Dif.'+NewLine+
'WITHIN=Dentro'+NewLine+
'EXTENDED=Extendidas'+NewLine+
'STANDARD=Estandard'+NewLine+
'STATS=Estadнstica'+NewLine+
'FINANCIAL=Financieiras'+NewLine+
'OTHER=Outras'+NewLine+
'TEECHART GALLERY=Galerнa de Grбficos TeeChart'+NewLine+
'CONNECTING LINES=Lнneas de Conexiуn'+NewLine+
'REDUCTION=Reducciуn'+NewLine+
'LIGHT=Luz'+NewLine+
'INTENSITY=Intensidade'+NewLine+
'FONT OUTLINES=Borde Fuentes'+NewLine+
'SMOOTH SHADING=Sombras suaves'+NewLine+
'AMBIENT LIGHT=Luz Ambiente'+NewLine+
'MOUSE ACTION=Acciуn do Ratуn'+NewLine+
'CLOCKWISE=Segun horario'+NewLine+
'ANGLE INCREMENT=Incremento Angulo'+NewLine+
'RADIUS INCREMENT=Incremento Radio'+NewLine+
'PRINTER=Impresora'+NewLine+
'SETUP=Opcions'+NewLine+
'ORIENTATION=Orientaciуn'+NewLine+
'PORTRAIT=Vertical'+NewLine+
'LANDSCAPE=Horizontal'+NewLine+
'MARGINS (%)=Marxes (%)'+NewLine+
'MARGINS=Marxes'+NewLine+
'DETAIL=Detalle'+NewLine+
'MORE=Mбs'+NewLine+
'PROPORTIONAL=Proporcional'+NewLine+
'VIEW MARGINS=Ver Marxes'+NewLine+
'RESET MARGINS=Mбrg. Defecto'+NewLine+
'PRINT=Imprimir'+NewLine+
'TEEPREVIEW EDITOR=Editor Impresiуn Preliminar'+NewLine+
'ALLOW MOVE=Permitir Mover'+NewLine+
'ALLOW RESIZE=Permitir Redimensionar'+NewLine+
'SHOW IMAGE=Ver Imaxe'+NewLine+
'DRAG IMAGE=Arrastrar Imaxe'+NewLine+
'AS BITMAP=Como mapa de bits'+NewLine+
'SIZE %=Tamaсo %'+NewLine+
'FIELDS=Campos'+NewLine+
'SOURCE=Orixe'+NewLine+
'SEPARATOR=Separador'+NewLine+
'NUMBER OF HEADER LINES=Lнneas de cabecera'+NewLine+
'COMMA=Coma'+NewLine+
'EDITING=Editando'+NewLine+
'TAB=Tabulaciуn'+NewLine+
'SPACE=Espacio'+NewLine+
'ROUND RECTANGLE=Rectбng. Redondeado'+NewLine+
'BOTTOM=Abaixo'+NewLine+
'RIGHT=Dereita'+NewLine+
'C PEN=Lбpiz C'+NewLine+
'R PEN=Lбpiz R'+NewLine+
'C LABELS=Textos C'+NewLine+
'R LABELS=Textos R'+NewLine+
'MULTIPLE BAR=Barras Mъltiples'+NewLine+
'MULTIPLE AREAS=Areas Mъltiples'+NewLine+
'STACK GROUP=Grupo de Apilado'+NewLine+
'BOTH=Ambos'+NewLine+
'BACK DIAGONAL=Diagonal Invertida'+NewLine+
'B.DIAGONAL=Diagonal Invertida'+NewLine+
'DIAG.CROSS=Cruz en Diagonal'+NewLine+
'WHISKER=Whisker'+NewLine+
'CROSS=Cruz'+NewLine+
'DIAGONAL CROSS=Cruz en Diagonal'+NewLine+
'LEFT RIGHT=Esquerda Dereita'+NewLine+
'RIGHT LEFT=Dereita Esquerda'+NewLine+
'FROM CENTER=Desde o centro'+NewLine+
'FROM TOP LEFT=Desde Esq. Arriba'+NewLine+
'FROM BOTTOM LEFT=Desde Esq. Abaixo'+NewLine+
'SHOW WEEKDAYS=Ver Laborables'+NewLine+
'SHOW MONTHS=Ver Meses'+NewLine+
'SHOW PREVIOUS BUTTON=Ver Botуn Anterior'+NewLine+
'SHOW NEXT BUTTON=Ver Botуn Seguinte'+NewLine+
'TRAILING DAYS=Ver outros Dнas'+NewLine+
'SHOW TODAY=Ver Hoxe'+NewLine+
'TRAILING=Outros Dнas'+NewLine+
'LOWERED=Afundido'+NewLine+
'RAISED=Elevado'+NewLine+
'HORIZ. OFFSET=Desplaz. Horiz.'+NewLine+
'VERT. OFFSET=Desplaz. Vert.'+NewLine+
'INNER=Dentro'+NewLine+
'LEN=Long.'+NewLine+
'AT LABELS ONLY=Sуlo nas etiquetas'+NewLine+
'MAXIMUM=Mбximo'+NewLine+
'MINIMUM=Mнnimo'+NewLine+
'CHANGE=Cambiar'+NewLine+
'LOGARITHMIC=Logarнtmico'+NewLine+
'LOG BASE=Base Log.'+NewLine+
'DESIRED INCREMENT=Incremento'+NewLine+
'(INCREMENT)=(Incremento)'+NewLine+
'MULTI-LINE=Multi-Lнnea'+NewLine+
'MULTI LINE=Multilнnea'+NewLine+
'RESIZE CHART=Redim. Grбfico'+NewLine+
'X AND PERCENT=X e Porcentaxe'+NewLine+
'X AND VALUE=X e Valor'+NewLine+
'RIGHT PERCENT=Porcentaxe dereita'+NewLine+
'LEFT PERCENT=Porcentaxe esquerda'+NewLine+
'LEFT VALUE=Valor esquerda'+NewLine+
'RIGHT VALUE=Valor dereita'+NewLine+
'PLAIN=Texto'+NewLine+
'LAST VALUES=Ultimos Valores'+NewLine+
'SERIES VALUES=Valores das Series'+NewLine+
'SERIES NAMES=Nombres das Series'+NewLine+
'NEW=Novo'+NewLine+
'EDIT=Editar'+NewLine+
'PANEL COLOR=Cor do fondo'+NewLine+
'TOP BOTTOM=Arriba Abaixo'+NewLine+
'BOTTOM TOP=Abaixo Arriba'+NewLine+
'DEFAULT ALIGNMENT=Alineaciуn defecto'+NewLine+
'EXPONENTIAL=Exponencial'+NewLine+
'LABELS FORMAT=Formato Etiquetas'+NewLine+
'MIN. SEPARATION %=Min. Separaciуn %'+NewLine+
'YEAR=Ano'+NewLine+
'MONTH=Mes'+NewLine+
'WEEK=Semana'+NewLine+
'WEEKDAY=Dia Laborable'+NewLine+
'MARK=Marcas'+NewLine+
'ROUND FIRST=Redondear primeira'+NewLine+
'LABEL ON AXIS=Etiqueta en eixo'+NewLine+
'COUNT=Nъmero'+NewLine+
'POSITION %=Posiciуn %'+NewLine+
'START %=Empeza %'+NewLine+
'END %=Termina %'+NewLine+
'OTHER SIDE=Lado oposto'+NewLine+
'INTER-CHAR SPACING=Espacio entre caracteres'+NewLine+
'VERT. SPACING=Espaciado Vertical'+NewLine+
'POSITION OFFSET %=Desplazamento %'+NewLine+
'GENERAL=Xeral'+NewLine+
'MANUAL=Manual'+NewLine+
'PERSISTENT=Persistente'+NewLine+
'PANEL=Panel'+NewLine+
'ALIAS=Alias'+NewLine+
'2D=2D'+NewLine+
'ADX=ADX'+NewLine+
'BOLLINGER=Bollinger'+NewLine+
'TEEOPENGL EDITOR=Editor de OpenGL'+NewLine+
'FONT 3D DEPTH=Profund. Fuentes'+NewLine+
'NORMAL=Normal'+NewLine+
'TEEFONT EDITOR=Editor de Fuente'+NewLine+
'CLIP POINTS=Ocultar'+NewLine+
'CLIPPED=Oculta'+NewLine+
'3D %=3D %'+NewLine+
'QUANTIZE=Cuantifica'+NewLine+
'QUANTIZE 256=Cuantifica 256'+NewLine+
'DITHER=Reduce'+NewLine+
'VERTICAL SMALL=Vertical Pequeno'+NewLine+
'HORIZ. SMALL=Horizontal Pequeno'+NewLine+
'DIAG. SMALL=Diagonal Pequeno'+NewLine+
'BACK DIAG. SMALL=Diagonal Invert. Peq.'+NewLine+
'DIAG. CROSS SMALL=Cruz Diagonal Peq.'+NewLine+
'MINIMUM PIXELS=Mнnimos pixels'+NewLine+
'ALLOW SCROLL=Permitir Desplaz.'+NewLine+
'SWAP=Cambiar'+NewLine+
'GRADIENT EDITOR=Editor de Gradiente'+NewLine+
'TEXT STYLE=Estilo do texto'+NewLine+
'DIVIDING LINES=Lнneas de Divisiуn'+NewLine+
'SYMBOLS=Sнmbolos'+NewLine+
'CHECK BOXES=Casillas'+#13

{$IFDEF LCL}
;  TeeGalicianLanguage.Text:=TeeGalicianLanguage.Text
{$ENDIF}

+
'FONT SERIES COLOR=Cor das Series'+NewLine+
'LEGEND STYLE=Estilo da Lenda'+NewLine+
'POINTS PER PAGE=Puntos por pбxina'+NewLine+
'SCALE LAST PAGE=Escalar ъltima pбxina'+NewLine+
'CURRENT PAGE LEGEND=Lenda con pбxina actual'+NewLine+
'BACKGROUND=Fondo'+NewLine+
'BACK IMAGE=Imaxe fondo'+NewLine+
'STRETCH=Axustar'+NewLine+
'TILE=Mosaico'+NewLine+
'BORDERS=Bordes'+NewLine+
'CALCULATE EVERY=Calcular cada'+NewLine+
'NUMBER OF POINTS=Nъmero de puntos'+NewLine+
'RANGE OF VALUES=Rango de valores'+NewLine+
'FIRST=Primeiro'+NewLine+
'LAST=Ultimo'+NewLine+
'ALL POINTS=Todos os puntos'+NewLine+
'DATA SOURCE=Orixe de Datos'+NewLine+
'WALLS=Parede'+NewLine+
'PAGING=Pбxina'+NewLine+
'CLONE=Duplicar'+NewLine+
'TITLES=Tнtulo'+NewLine+
'TOOLS=Ferramentas'+NewLine+
'EXPORT=Exportar'+NewLine+
'CHART=Grбfico'+NewLine+
'BACK=Fondo'+NewLine+
'LEFT AND RIGHT=Esq. e Dereita'+NewLine+
'SELECT A CHART STYLE=Seleccione tipo de Grбfico'+NewLine+
'SELECT A DATABASE TABLE=Seleccione unha Tabla'+NewLine+
'TABLE=Tabla'+NewLine+
'SELECT THE DESIRED FIELDS TO CHART=Seleccione os campos a graficar'+NewLine+
'SELECT A TEXT LABELS FIELD=Campo de etiquetas'+NewLine+
'CHOOSE THE DESIRED CHART TYPE=Seleccione o tipo dexesado'+NewLine+
'CHART PREVIEW=Visiуn Preliminar'+NewLine+
'SHOW LEGEND=Ver Lenda'+NewLine+
'SHOW MARKS=Ver Marcas'+NewLine+
'FINISH=Rematar'+NewLine+
'RANDOM=Aleatorio'+NewLine+
'DRAW EVERY=Debuxar cada'+NewLine+
'ARROWS=Flechas'+NewLine+
'ASCENDING=Ascendente'+NewLine+
'DESCENDING=Descendente'+NewLine+
'VERTICAL AXIS=Eixo Vertical'+NewLine+
'DATETIME=Data/Hora'+NewLine+
'TOP AND BOTTOM=Superior e Inferior'+NewLine+
'HORIZONTAL AXIS=Eixo Horizontal'+NewLine+
'PERCENTS=Porcentaxes'+NewLine+
'VALUES=Valores'+NewLine+
'FORMATS=Formatos'+NewLine+
'SHOW IN LEGEND=Ver en Lenda'+NewLine+
'SORT=Orden'+NewLine+
'MARKS=Marcas'+NewLine+
'BEVEL INNER=Marco interior'+NewLine+
'BEVEL OUTER=Marco exterior'+NewLine+
'PANEL EDITOR=Editor de Panel'+NewLine+
'CONTINUOUS=Continuos'+NewLine+
'HORIZ. ALIGNMENT=Alineaciуn Horiz.'+NewLine+
'EXPORT CHART=Exportar Grбfico'+NewLine+
'BELOW %=Inferior a %'+NewLine+
'BELOW VALUE=Inferior a Valor'+NewLine+
'NEAREST POINT=Punto cercano'+NewLine+
'DRAG MARKS=Mover Marcas'+NewLine+
'TEECHART PRINT PREVIEW=Impresiуn Preliminar'+NewLine+
'X VALUE=Valor X'+NewLine+
'X AND Y VALUES=Valores X Y'+NewLine+
'SHININESS=Brillo'+NewLine+
'ALL SERIES VISIBLE=Todas as Series Visibles'+NewLine+
'MARGIN=Marxen'+NewLine+
'DIAGONAL=Diagonal'+NewLine+
'LEFT TOP=Esquerda Arriba'+NewLine+
'LEFT BOTTOM=Esquerda Abaixo'+NewLine+
'RIGHT TOP=Dereita Arriba'+NewLine+
'RIGHT BOTTOM=Dereita Abaixo'+NewLine+
'EXACT DATE TIME=Data/Hora Exacta'+NewLine+
'RECT. GRADIENT=Gradiente'+NewLine+
'CROSS SMALL=Cruz pequena'+NewLine+
'AVG=Media'+NewLine+
'FUNCTION=Funciуn'+NewLine+
'AUTO=Auto'+NewLine+
'ONE MILLISECOND=Un milisegundo'+NewLine+
'ONE SECOND=Un segundo'+NewLine+
'FIVE SECONDS=Cinco segundos'+NewLine+
'TEN SECONDS=Dez segundos'+NewLine+
'FIFTEEN SECONDS=Quince segundos'+NewLine+
'THIRTY SECONDS=Trinta segundos'+NewLine+
'ONE MINUTE=Un minuto'+NewLine+
'FIVE MINUTES=Cinco minutos'+NewLine+
'TEN MINUTES=Dez minutos'+NewLine+
'FIFTEEN MINUTES=Quince minutos'+NewLine+
'THIRTY MINUTES=Trinta minutos'+NewLine+
'TWO HOURS=Dous horas'+NewLine+
'SIX HOURS=Seis horas'+NewLine+
'TWELVE HOURS=Doce horas'+NewLine+
'ONE DAY=Un dia'+NewLine+
'TWO DAYS=Dous dias'+NewLine+
'THREE DAYS=Tres dias'+NewLine+
'ONE WEEK=Una semana'+NewLine+
'HALF MONTH=Medio mes'+NewLine+
'ONE MONTH=Un mes'+NewLine+
'TWO MONTHS=Dous meses'+NewLine+
'THREE MONTHS=Tres meses'+NewLine+
'FOUR MONTHS=Catro meses'+NewLine+
'SIX MONTHS=Seis meses'+NewLine+
'IRREGULAR=Irregular'+NewLine+
'CLICKABLE=Clicable'+NewLine+
'ROUND=Redondo'+NewLine+
'FLAT=Plano'+NewLine+
'PIE=Pastel'+NewLine+
'HORIZ. BAR=Barra Horiz.'+NewLine+
'BUBBLE=Burbulla'+NewLine+
'SHAPE=Forma'+NewLine+
'POINT=Puntos'+NewLine+
'FAST LINE=Lнnea Rбpida'+NewLine+
'CANDLE=Vela'+NewLine+
'VOLUME=Volumen'+NewLine+
'HORIZ LINE=Lнnea Horiz.'+NewLine+
'SURFACE=Superfнcie'+NewLine+
'LEFT AXIS=Eixo Esquerdo'+NewLine+
'RIGHT AXIS=Eixo Dereito'+NewLine+
'TOP AXIS=Eixo Superior'+NewLine+
'BOTTOM AXIS=Eixo Inferior'+NewLine+
'CHANGE SERIES TITLE=Cambiar Tнtulo de Series'+NewLine+
'DELETE %S ?=Eliminar %s ?'+NewLine+
'DESIRED %S INCREMENT=Incremento %s deseado'+NewLine+
'INCORRECT VALUE. REASON: %S=Valor incorrecto. Razуn: %s'+NewLine+
'FILLSAMPLEVALUES NUMVALUES MUST BE > 0=FillSampleValues. Nъmero de valores debe ser > 0.'+NewLine+
'VISIT OUR WEB SITE !=Visite nuestra Web !'+NewLine+
'SHOW PAGE NUMBER=Ver Nъmero de Pбxina'+NewLine+
'PAGE NUMBER=Nъmero de Pбxina'+NewLine+
'PAGE %D OF %D=Pбx. %d de %d'+NewLine+
'TEECHART LANGUAGES=Linguaxes de TeeChart'+NewLine+
'CHOOSE A LANGUAGE=Escolla un idioma'+NewLine+
'SELECT ALL=Seleccionar Todas'+NewLine+
'MOVE UP=Mover Arriba'+NewLine+
'MOVE DOWN=Mover Abaixo'+NewLine+
'DRAW ALL=Debuxar todo'+NewLine+
'TEXT FILE=Archivo de Texto'+NewLine+
'IMAG. SYMBOL=Sнmbolo Imax.'+NewLine+
'DRAG REPAINT=Repinta todo'+NewLine+
'NO LIMIT DRAG=Sen lнmites arrastre'+NewLine+
'PERIOD=Periodo'+NewLine+
'UP=Enriba'+NewLine+
'DOWN=Abaixo'+NewLine+
'SHADOW EDITOR=Editor de sombras'+NewLine+
'CALLOUT=Enlace'+NewLine+
'TEXT ALIGNMENT=Alineaciуn do texto'+NewLine+
'DISTANCE=Distancia'+NewLine+
'ARROW HEAD=Punta da flecha'+NewLine+
'POINTER=Punteiro'+NewLine+
'AVAILABLE LANGUAGES=Lenguaxes disponibles'+NewLine+
'CALCULATE USING=Calcular usando'+NewLine+
'EVERY NUMBER OF POINTS=Cada numero de pontos'+NewLine+
'EVERY RANGE=Cada rango'+NewLine+
'INCLUDE NULL VALUES=Incluir valores nulos'+NewLine+
'DATE=Data'+NewLine+
'ENTER DATE=Introduzca data'+NewLine+
'ENTER TIME=Introduzca fecha'+NewLine+
'BEVEL SIZE=Tamaсo do bisel'+NewLine+
'CYLINDER=Cilindro'+NewLine+
'SLANT CUBE=Cubo inclinado'+NewLine+
'TICK LINES=Lineas ticks'+NewLine+
'% BAR DEPTH=% Profundidade da barra'+NewLine+
'DEVIATION=Desviaciуn'+NewLine+
'UPPER=Superior'+NewLine+
'LOWER=Inferior'+NewLine+
'FILL 80%=Recheo 80%'+NewLine+
'FILL 60%=Recheo 60%'+NewLine+
'FILL 40%=Recheo 40%'+NewLine+
'FILL 20%=Recheo 20%'+NewLine+
'FILL 10%=Recheo 10%'+NewLine+
'ZIG ZAG=Zig zag'+NewLine+
'METAL=Metal'+NewLine+
'WOOD=Madeira'+NewLine+
'STONE=Rocha'+NewLine+
'CLOUDS=Nubes'+NewLine+
'GRASS=Grama'+NewLine+
'FIRE=Fogo'+NewLine+
'SNOW=Neve'+NewLine+
'NOTHING=Ningun'+NewLine+
'LEFT TRIANGLE=Triбngulo ezquerdo'+NewLine+
'RIGHT TRIANGLE=Triбngulo dereito'+NewLine+
'HIGH-LOW=Alto-baixo'+NewLine+
'CONSTANT=Constante'+NewLine+
'VIEW SERIES NAMES=Nomes da serie'+NewLine+
'SHOW LABELS=Mostrar etiquetas'+NewLine+
'SHOW COLORS=Mostrar cores'+NewLine+
'XYZ SERIES=Series XYZ'+NewLine+
'SHOW X VALUES=Mostrar valores X'+NewLine+
'EDIT COLOR=Editar cor'+NewLine+
'DEFAULT COLOR=Cor por defecto'+NewLine+
'MAKE NULL POINT=Facer ponto nulo'+NewLine+
'APPEND ROW=Aсadir lнnea'+NewLine+
'DELETE ROW=Borrar lнnea'+NewLine+
'TEXT FONT=Tipo do texto'+NewLine+
'SMOOTH=Suavizar'+NewLine+
'CHART THEME SELECTOR=Selector do tipo da grбfica'+NewLine+
'PREVIEW=Vista previa'+NewLine+
'THEMES=Temas'+NewLine+
'COLOR PALETTE=Paleta de cor'+NewLine+
'VIEW 3D=Vista 3D'+NewLine+
'SCALE=Escala'+NewLine+
'MARGIN %=Marxen %'+NewLine+
'VOLUME SERIES=Series de volumen'+NewLine+
'ACCUMULATE=Acumulado'+NewLine+
'DRAW BEHIND AXES=Dibuxar tras eixos'+NewLine+
'X GRID EVERY=Reixa X cada'+NewLine+
'Z GRID EVERY=Reixa Z cada'+NewLine+
'AXIS MAXIMUM=Eixo mбximo'+NewLine+
'AXIS CENTER=Eixo centrado'+NewLine+
'AXIS MINIMUM=Eixo mнnimo'+NewLine+
'DAILY (NONE)=Diario (ningun)'+NewLine+
'WEEKLY=Semanal'+NewLine+
'MONTHLY=Mensual'+NewLine+
'BI-MONTHLY=Bimensual'+NewLine+
'QUARTERLY=Trimestral'+NewLine+
'YEARLY=Anual'+NewLine+
'DATE PERIOD=Periodo data'+NewLine+
'TIME PERIOD=Periodo tempo'+NewLine+
'INTERPOLATE=Interpolar'+NewLine+
'USE SERIES Z=Usar series Z'+NewLine+
'START X=Inicio X'+NewLine+
'STEP=Paso'+NewLine+
'NUM. POINTS=Num. pontos'+NewLine+
'COLOR EACH LINE=Corar cada lнnea'+NewLine+
'CASE SENSITIVE=Tipo sensitivo'+NewLine+
'SORT BY=Ordenar por'+NewLine+
'CALCULATION=Cбlculo'+NewLine+
'GROUP=Grupo'+NewLine+
'DRAG STYLE=Estilo do arrastre'+NewLine+
'WEIGHT=Peso'+NewLine+
'EDIT LEGEND=Editar lenda'+NewLine+
'IGNORE NULLS=Ignorar nulos'+NewLine+
'NUMERIC FORMAT=Formato numйrico'+NewLine+
'DATE TIME=Data e hora'+NewLine+
'GEOGRAPHIC=Xeogrбfico'+NewLine+
'DECIMALS=Decimais'+NewLine+
'FIXED=Fixo'+NewLine+
'THOUSANDS=Centos'+NewLine+
'CURRENCY=Moneda'+NewLine+
'VIEWS=Vistas'+NewLine+
'OFFSET=Desplazameto'+NewLine+
'ALTERNATE=Alternar'+NewLine+
'ZOOM ON UP LEFT DRAG=Arrastra arriba ezq.'+NewLine+
'LIGHT 0=Lumbre 0'+NewLine+
'LIGHT 1=Lumbre 1'+NewLine+
'LIGHT 2=Lumbre 2'+NewLine+
'FIXED POSITION=Posiciуn fixa'+NewLine+
'DRAW STYLE=Estilo de dibuxo'+NewLine+
'POINTS=Pontos'+NewLine+
'NO CHECK BOXES=Caixa non'+NewLine+
'RADIO BUTTONS=Botуn de elecciуn'+NewLine+
'DEFAULT BORDER=Borde por defecto'+NewLine+
'SQUARED=Cuadriculado'+NewLine+
'SEPARATION=Separaciуn'+NewLine+
'ROUND BORDER=Borde curvado'+NewLine+
'Z DATETIME=Data/hora z'+NewLine+
'SYMBOL=Simbolo'+NewLine+
'NUMBER OF SAMPLE VALUES=Nъmero dos valores do exemplo'+NewLine+
'AUTO HIDE=Auto ocultar'+NewLine+
'DIF. LIMIT=Lнmite dif.'+NewLine+
'RESIZE PIXELS TOLERANCE=Tolerancia no cambio pixels'+NewLine+
'FULL REPAINT=Recheo total'+NewLine+
'END POINT=Ponto final'+NewLine+
'SINGLE=Ъnico'+NewLine+
'REMOVE CUSTOM COLORS=Eliminar cores'+NewLine+
'GALLERY=Galerнa'+NewLine+
'INVERTED GRAY=Grнs invertido'+NewLine+
'RAINBOW=Arcodavella'+NewLine+
'USE PALETTE MINIMUM=Usar paleta mнnima'+NewLine+
'BAND 1=Banda 1'+NewLine+
'BAND 2=Banda 2'+NewLine+
'GRID 3D SERIES=Series de reixa 3D'+NewLine+
'TRANSPOSE NOW=Facer transpuesta agora'+NewLine+
'TEECHART LIGHTING=Iluminaciуn TeeChart'+NewLine+
'FACTOR=Factor'+NewLine+
'LINEAR=Lineal'+NewLine+
'SPOTLIGHT=Punto daluz'+NewLine+
'PERIOD 1=Periodo 1'+NewLine+
'PERIOD 2=Periodo 2'+NewLine+
'PERIOD 3=Periodo 3'+NewLine+
'HISTOGRAM=Histograma'+NewLine+
'EXP. LINE=Lнnea exp.'+NewLine+
'MACD=MACD'+NewLine+
'SHAPE INDEX=Indice da sombra'+NewLine+
'CLOSED=Pechado'+NewLine+
'WEIGHTED=Peso'+NewLine+
'WEIGHTED BY INDEX=Peso por нndice'+NewLine+
'DESIGN TIME OPTIONS=Opciones en tempo de diseсo'+NewLine+
'LANGUAGE=Lenguaxe'+NewLine+
'CHART GALLERY=Galerнa de graficas'+NewLine+
'MODE=Modo'+NewLine+
'CHART EDITOR=Editor da grafica'+NewLine+
'REMEMBER SIZE=Lembrar tamaсo'+NewLine+
'REMEMBER POSITION=Lembrar posiciуn'+NewLine+
'TREE MODE=Modo бrbore'+NewLine+
'RESET=Resetear'+NewLine+
'NEW CHART=Nova grбfica'+NewLine+
'DEFAULT THEME=Tema por defecto'+NewLine+
'TEECHART DEFAULT=TeeChart tнpico'+NewLine+
'CLASSIC=Clбsico'+NewLine+
'WEB=Web'+NewLine+
'WINDOWS XP=Windows XP'+NewLine+
'BLUES=Azuis'+NewLine+
'DARK BORDER=Borde escuro'+NewLine+
'MULTIPLE PIES=Multiples tartas'+NewLine+
'3D GRADIENT=Gradiente 3D'+NewLine+
'DISABLE=Desactivar'+NewLine+
'COLOR EACH SLICE=Corear cada trozo'+NewLine+
'PIE SERIES=Series de tartas'+NewLine+
'FOCUS=Foco'+NewLine+
'EXPLODE=Explotar'+NewLine+
'BASE LINE=Linea base'+NewLine+
'BOX SIZE=Tamaсo da caixa'+NewLine+
'REVERSAL AMOUNT=Cantidade de inversiуn'+NewLine+
'PERCENTAGE=Porcentaxe'+NewLine+
'COMPLETE R.M.S.=R.M.S. Completo'+NewLine+
'BUTTON=Botуn'+NewLine+
'ALL=Todo'+NewLine+
'INITIAL DELAY=Pausa inicial'+NewLine+
'THUMB=Pulgar'+NewLine+
'AUTO-REPEAT=Auto repeticiуn'+NewLine+
'BACK COLOR=Cor do fondo'+NewLine+
'HANDLES=Maneixadores'+NewLine+
'ALLOW RESIZE CHART=Permitir cambiar tamano'+NewLine+
'LOOP=Bucle'+NewLine+
'START AT MIN. VALUE=Empezar no valor mнnimo'+NewLine+
'EXECUTE !=Executar'+NewLine+
'ONE WAY=Direcciуn ъnica'+NewLine+
'SERIES 2=Series 2'+NewLine+
'DRAW BEHIND SERIES=Dibuxar tra-las series'+NewLine+
'WEB URL=Direcciуn Web'+NewLine+
'SELF STACK=Apilado propio'+NewLine+
'CELL=Celda'+NewLine+
'ROW=Fila'+NewLine+
'COLUMN=Columna'+NewLine+
'SIDE LINES=Lineas de lнmite'+NewLine+
'FAST BRUSH=Brocha rбpida'+NewLine+
'SVG OPTIONS=Opciones SVG'+NewLine+
'TEXT ANTI-ALIAS=Suavizado do texto'+NewLine+
'CHART FROM TEMPLATE (*.TEE FILE)=Grбfica desde a plantilla (*.tee file)'+NewLine+
'THEME=Tema'+NewLine+
'OPEN TEECHART TEMPLATE FILE FROM=Abrir plantilla da grбfica desde'+NewLine+
'EXPORT DIALOG=Dialogo da exportaciуn'+NewLine+
'BINARY=Binario'+NewLine+
'TEXT QUOTES=Comillas do texto'+NewLine+
'POINT COLORS=Cores do ponto'+NewLine+
'OUTLINE GRADIENT=Perfнl do gradiente'+NewLine+
'PERIMETER=Perнmetro'+NewLine+
'BUSINESS=Comercial'+NewLine+
'CARIBE SUN=Sol caribeсo'+NewLine+
'CLEAR DAY=Dia claro'+NewLine+
'DESERT=Deserto'+NewLine+
'FARM=Granxa'+NewLine+
'FUNKY=Funky'+NewLine+
'GOLF=Golf'+NewLine+
'HOT=Cбlido'+NewLine+
'NIGHT=Noite'+NewLine+
'SEA=Mar'+NewLine+
'SEA 2=Mar 2'+NewLine+
'SUNSET=Posta de sol'+NewLine+
'TROPICAL=Tropical'+NewLine+
'BALANCE=Balance'+NewLine+
'RADIAL OFFSET=Desplazamento radial'+NewLine+
'RADIAL=Radial'+NewLine+
'DIAGONAL UP=Diagonal arriba'+NewLine+
'DIAGONAL DOWN=Diagonal abaixo'+NewLine+
'COVER=Cuberta'+NewLine+
'HIDE TRIANGLES=Ocultar triбgulos'+NewLine+
'ARROW WIDTH=Anchura da flecha'+NewLine+
'ARROW HEIGHT=Altura da flecha'+NewLine+
'MIRRORED=Reflexado'+NewLine+
'VALUE SOURCE=Orixen do valor'+NewLine+
'GRID EVERY=Reixa cada'+NewLine+
'CROSS POINTS=Pontos cruze'+NewLine+
'SMOOTHING=Suavizado'+NewLine+
'VOLUME OSCILLATOR=Oscilador volumen'
;
  end;
end;

Procedure TeeSetGalician;
begin
  TeeCreateGalician;
  TeeLanguage:=TeeGalicianLanguage;
  TeeGalicianConstants;
  TeeLanguageHotKeyAtEnd:=False;
  TeeLanguageCanUpper:=True;
end;

initialization
finalization
  FreeAndNil(TeeGalicianLanguage);
end.
