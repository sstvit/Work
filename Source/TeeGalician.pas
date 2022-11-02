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
  TeeMsg_LegendFirstValue   :='O índice do primeiro valor da lenda debe ser> 0';
  TeeMsg_LegendColorWidth   :='Ancho da cor da lenda > 0%';
  TeeMsg_SeriesSetDataSource:='Non hai Gráfico pai para validar o Orixe de datos';
  TeeMsg_SeriesInvDataSource:='Orixe de datos non válido: %s';
  TeeMsg_AxisLogDateTime    :='Eixo Data/Hora non pode ser Logarítmico';
  TeeMsg_AxisLogNotPositive :='Valores Min. e Max. do Eixo Logarítmico deben ser >= 0';
  TeeMsg_AxisLabelSep       :='% Separación de etiquetas debe ser > 0';
  TeeMsg_AxisIncrementNeg   :='Incremento do eixo debe ser >= 0';
  TeeMsg_AxisMinMax         :='Valor mínimo do eixo debe ser <= Mínimo';
  TeeMsg_AxisMaxMin         :='Valor máximo de eixo debe ser >= Mínimo';
  TeeMsg_AxisLogBase        :='Base do eixo logarítmico debe ser >= 2';
  TeeMsg_MaxPointsPerPage   :='Número de puntos por páxina debe ser >= 0';
  TeeMsg_CircularSeries     :='Non se permiten referencias circulares de Series';

  TeeMsg_DefaultPercentOf   :='%s de %s';
  TeeMsg_DefaultPercentOf2  :='%s'+NewLine+'de %s';
  TeeMsg_DefPercentFormat   :='##0.## %';
  TeeMsg_DefValueFormat     :='#,##0.###';
  TeeMsg_DefLogValueFormat  :='#.0 "x10" E+0';
  TeeMsg_AxisTitle          :='Título Eixo';
  TeeMsg_AxisLabels         :='Etiquetas Eixo';
  TeeMsg_RefreshInterval    :='O Intervalo de refresco debe estar entre 0 e 60';
  TeeMsg_SeriesParentNoSelf :='¡O Series.ParentChart non son eu!';
  TeeMsg_GalleryLine        :='Línea';
  TeeMsg_GalleryPoint       :='Punto';
  TeeMsg_GalleryArea        :='Area';
  TeeMsg_GalleryBar         :='Barra';
  TeeMsg_GalleryHorizBar    :='Barra Horiz.';
  TeeMsg_Stack              :='Apilado';
  TeeMsg_GalleryPie         :='Pastel';
  TeeMsg_GalleryCircled     :='Circular';
  TeeMsg_GalleryFastLine    :='Línea rápida';
  TeeMsg_GalleryHorizLine   :='Línea Horiz.';

  TeeMsg_PieSample1         :='Coches';
  TeeMsg_PieSample2         :='Teléfonos';
  TeeMsg_PieSample3         :='Tablas';
  TeeMsg_PieSample4         :='Monitores';
  TeeMsg_PieSample5         :='Lámparas';
  TeeMsg_PieSample6         :='Teclados';
  TeeMsg_PieSample7         :='Bicis';
  TeeMsg_PieSample8         :='Sillas';

  TeeMsg_GalleryLogoFont    :='Courier New';
  TeeMsg_Editing            :='Editando %s';

  TeeMsg_GalleryStandard    :='Estandard';
  TeeMsg_GalleryExtended    :='Extendidas';
  TeeMsg_GalleryFunctions   :='Funcions';

  TeeMsg_EditChart          :='E&ditar Gráfico...';
  TeeMsg_PrintPreview       :='&Previsualizar...';
  TeeMsg_ExportChart        :='E&xportar Gráfico...';
  TeeMsg_CustomAxes         :='Eixos Personalizados...';

  TeeMsg_InvalidEditorClass :='%s: Clase Editor non válida: %s';
  TeeMsg_MissingEditorClass :='%s: no ten cadro de edición';

  TeeMsg_GalleryArrow       :='Flecha';

  TeeMsg_ExpFinish          :='&Finalizar';
  TeeMsg_ExpNext            :='&Seguinte >';

  TeeMsg_GalleryGantt       :='Gantt';

  TeeMsg_GanttSample1       :='Deseño';
  TeeMsg_GanttSample2       :='Prototipo';
  TeeMsg_GanttSample3       :='Desenvolvemento';
  TeeMsg_GanttSample4       :='Ventas';
  TeeMsg_GanttSample5       :='Marketing';
  TeeMsg_GanttSample6       :='Testear';
  TeeMsg_GanttSample7       :='Manufac.';
  TeeMsg_GanttSample8       :='Debugando';
  TeeMsg_GanttSample9       :='Nova Versión';
  TeeMsg_GanttSample10      :='Finanzas';

  TeeMsg_ChangeSeriesTitle  :='Trocar Título das Series';
  TeeMsg_NewSeriesTitle     :='Novo Título da Serie:';
  TeeMsg_DateTime           :='Data/Hora';
  TeeMsg_TopAxis            :='Eixo superior';
  TeeMsg_BottomAxis         :='Eixo inferior';
  TeeMsg_LeftAxis           :='Eixo esquerdo';
  TeeMsg_RightAxis          :='Eixo dereito';

  TeeMsg_SureToDelete       :='¿Eliminar  %s?';
  TeeMsg_DateTimeFormat     :='For&mato Data/Hora:';
  TeeMsg_Default            :='Defecto';
  TeeMsg_ValuesFormat       :='For&mato Valores:';
  TeeMsg_Maximum            :='Máximo';
  TeeMsg_Minimum            :='Mínimo';
  TeeMsg_DesiredIncrement   :='Incremento Deseado %s';

  TeeMsg_IncorrectMaxMinValue:='Valor incorrecto. %s';
  TeeMsg_EnterDateTime      :='Introduzca [Nº de días] '+TeeMsg_HHNNSS;

  TeeMsg_SureToApply        :='¿Aplicar cambios?';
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

  TeeMsg_None               :='(ningún)';

  TeeMsg_PrivateDeclarations:='{ Declaracions privadas }';
  TeeMsg_PublicDeclarations :='{ Declaracions públicas }';

  TeeMsg_DefaultFontName    :=TeeMsg_DefaultEngFontName;

  TeeMsg_CheckPointerSize   :='Tamaño do punteiro debe ser maior que cero';

  tcAdditional              :='Additional';
  tcDControls               :='Data Controls';
  tcQReport                 :='QReport';

  TeeMsg_About              :='&Sobre o TeeChart...';

  TeeMsg_DataSet            :='Tabla/consulta';
  TeeMsg_AskDataSet         :='&Tabla/consulta:';

  TeeMsg_SingleRecord       :='Rexistro único';
  TeeMsg_AskDataSource      :='Orixe de &datos:';

  TeeMsg_Summary            :='Sumario';

  TeeMsg_FunctionPeriod     :='O periodo da función debe ser >= 0';

  TeeMsg_TeeChartWizard     :='Asistente TeeChart';

  TeeMsg_ClearImage         :='Quita&r';
  TeeMsg_BrowseImage        :='&Abrir...';

  TeeMsg_WizardSureToClose  :='¿Está seguro de pechar o Asistente TeeChart?';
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
  TeeMsg_Title              :='Título';
  TeeMsg_Foot               :='Pie';
  TeeMsg_Period             :='Periodo';
  TeeMsg_PeriodRange        :='Rango Periodo';
  TeeMsg_CalcPeriod         :='Calcular %s cada:';
  TeeMsg_SmallDotsPen       :='Puntitos';

  TeeMsg_InvalidTeeFile     :='Gráfico non válido en archivo *.'+TeeMsg_TeeExtension;
  TeeMsg_WrongTeeFileFormat :='Formato do archivo *.'+TeeMsg_TeeExtension+' incorrecto';
  TeeMsg_EmptyTeeFile       :='Archivo *.'+TeeMsg_TeeExtension+' valeiro';

  TeeMsg_ChartAxesCategoryName   := 'Eixos Gráfico';
  TeeMsg_ChartAxesCategoryDesc   := 'Propiedades e Eventos de Eixos';
  TeeMsg_ChartWallsCategoryName  := 'Paredes do Gráfico';
  TeeMsg_ChartWallsCategoryDesc  := 'Propiedades e Eventos da parede do gráfico';
  TeeMsg_ChartTitlesCategoryName := 'Títulos do Gráfico';
  TeeMsg_ChartTitlesCategoryDesc := 'Eventos e propiedades do título do gráfico';
  TeeMsg_Chart3DCategoryName     := 'Gráfico 3D';
  TeeMsg_Chart3DCategoryDesc     := 'Propiedades e eventos do gráfico 3D';

  TeeMsg_CustomAxesEditor       :='Personalizado ';
  TeeMsg_Series                 :='Series';
  TeeMsg_SeriesList             :='Series...';

  TeeMsg_PageOfPages            :='Páxina %d de %d';
  TeeMsg_FileSize               :='%d bytes';

  TeeMsg_First  :='Primeiro';
  TeeMsg_Prior  :='Anterior';
  TeeMsg_Next   :='Seguinte';
  TeeMsg_Last   :='Último';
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
  TeeMsg_ExportPanelNotSet := 'A propiedade Panel non está asignada.';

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
  TeeMsg_Triangle  :='Triángulos';
  TeeMsg_Star      :='Estrela';
  TeeMsg_Circle    :='Circulo';
  TeeMsg_DownTri   :='Tri. Baixo';
  TeeMsg_Cross     :='Cruz';
  TeeMsg_Diamond   :='Diamante';
  TeeMsg_NoLines   :='Sin líneas';
  TeeMsg_Stack100  :='Apilado 100%';
  TeeMsg_Pyramid   :='Pirámide';
  TeeMsg_Ellipse   :='Elipse';
  TeeMsg_InvPyramid:='Pirámide Inv.';
  TeeMsg_Sides     :='Caras';
  TeeMsg_SideAll   :='Todas as caras';
  TeeMsg_Patterns  :='Patrones';
  TeeMsg_Exploded  :='Expandido';
  TeeMsg_Shadow    :='Sombra';
  TeeMsg_SemiPie   :='Semi Tarta';
  TeeMsg_Rectangle :='Rectángulo';
  TeeMsg_VertLine  :='Lín.Vert.';
  TeeMsg_HorizLine :='Lín.Horiz.';
  TeeMsg_Line      :='Línea';
  TeeMsg_Cube      :='Cubo';
  TeeMsg_DiagCross :='Aspa';

  TeeMsg_CanNotFindTempPath    :='Non se pode localizar a carpeta Temp';
  TeeMsg_CanNotCreateTempChart :='Non se pode crear archivo Temp';
  TeeMsg_CanNotEmailChart      :='Non se pode enviar Gráfico por correo elec. Error Mapi: %d';

  TeeMsg_SeriesDelete :='Borrar Series: Indice de Series fora dos límites %d (0 a %d).';

  TeeMsg_AskLanguage  :='&Linguaxe...';

  { TeeProCo }
  TeeMsg_GalleryPolar       :='Polar';
  TeeMsg_GalleryCandle      :='Vela';
  TeeMsg_GalleryVolume      :='Volumen';
  TeeMsg_GallerySurface     :='Superfície';
  TeeMsg_GalleryContour     :='Contorno';
  TeeMsg_GalleryBezier      :='Bezier';
  TeeMsg_GalleryPoint3D     :='Puntos 3D';
  TeeMsg_GalleryRadar       :='Radar';
  TeeMsg_GalleryDonut       :='Donut';
  TeeMsg_GalleryCursor      :='Cursor';
  TeeMsg_GalleryBar3D       :='Barras 3D';
  TeeMsg_GalleryBigCandle   :='Vela Grande';
  TeeMsg_GalleryLinePoint   :='Punto Línea';
  TeeMsg_GalleryHistogram   :='Histograma';
  TeeMsg_GalleryWaterFall   :='Caida de Auga';
  TeeMsg_GalleryWindRose    :='Rosa dos Ventos';
  TeeMsg_GalleryClock       :='Reloxo';
  TeeMsg_GalleryColorGrid   :='Rella de Cor';
  TeeMsg_GalleryBoxPlot     :='Esquema Vertical';
  TeeMsg_GalleryHorizBoxPlot:='Esquema Horizontal';
  TeeMsg_GalleryBarJoin     :='Union de Barras';
  TeeMsg_GallerySmith       :='Smith';
  TeeMsg_GalleryPyramid     :='Pirámide';
  TeeMsg_GalleryMap         :='Mapa';

  TeeMsg_PolyDegreeRange     :='O grado polinomial debe estar entre 1 e 20';
  TeeMsg_AnswerVectorIndex   :='O índice da matriz de vectores debe estar entre 1 e %d';
  TeeMsg_FittingError        :='Non é posible calcular a axuste';
  TeeMsg_PeriodRange         :='O periodo debe ser >= 0';
  TeeMsg_ExpAverageWeight    :='Peso de Promedio Exp. debe estar entre 0 e 1';
  TeeMsg_GalleryErrorBar     :='Barras de Error';
  TeeMsg_GalleryError        :='Error';
  TeeMsg_GalleryHighLow      :='Alto-Baixo';
  TeeMsg_FunctionMomentum    :='Momento';
  TeeMsg_FunctionMomentumDiv :='Mom. División';
  TeeMsg_FunctionExpAverage  :='Promedio Exp.';
  TeeMsg_FunctionMovingAverage:='Media Móbil';
  TeeMsg_FunctionExpMovAve   :='Media Móbil Exp.';
  TeeMsg_FunctionRSI         :='R.S.I.';
  TeeMsg_FunctionCurveFitting:='Axuste á Curva';
  TeeMsg_FunctionTrend       :='Tendencia';
  TeeMsg_FunctionExpTrend    :='Tendencia Exp.';
  TeeMsg_FunctionLogTrend    :='Tendencia Logarítm.';
  TeeMsg_FunctionCumulative  :='Acumular';
  TeeMsg_FunctionStdDeviation:='Desviación Estand.';
  TeeMsg_FunctionBollinger   :='Bollinger';
  TeeMsg_FunctionRMS         :='Raiz Media Cuad.';
  TeeMsg_FunctionMACD        :='MACD';
  TeeMsg_FunctionStochastic  :='Estocástico';
  TeeMsg_FunctionADX         :='ADX';

  TeeMsg_FunctionCount       :='Contar';
  TeeMsg_LoadChart           :='Abrir TeeChart...';
  TeeMsg_SaveChart           :='Gardar TeeChart...';
  TeeMsg_TeeFiles            :='Archivos TeeChart Pro';

  TeeMsg_GallerySamples      :='Outras';
  TeeMsg_GalleryStats        :='Estadísticas';

  TeeMsg_CannotFindEditor    :='Non podo localizar o formulario %s';

  TeeMsg_CannotLoadChartFromURL:='Código de error: %d descargando gráfico da Web: %s';
  TeeMsg_CannotLoadSeriesDataFromURL:='Código de error: %d descargando datos de series da Web: %s';

  TeeMsg_Test                :='Test...';

  TeeMsg_ValuesDate          :='Data';
  TeeMsg_ValuesOpen          :='Apertura';
  TeeMsg_ValuesHigh          :='Alto';
  TeeMsg_ValuesLow           :='Baixo';
  TeeMsg_ValuesClose         :='Peche';
  TeeMsg_ValuesOffset        :='Desplazar';
  TeeMsg_ValuesStdError      :='Error Est.';

  TeeMsg_Grid3D              :='Rella3D';

  TeeMsg_LowBezierPoints     :='O Número de puntos Bezier debe ser > 1';

  { TeeCommander component... }

  TeeCommanMsg_Normal   :='Normal';
  TeeCommanMsg_Edit     :='Editar';
  TeeCommanMsg_Print    :='Imprimir';
  TeeCommanMsg_Copy     :='Copiar';
  TeeCommanMsg_Save     :='Gardar';
  TeeCommanMsg_3D       :='3D';

  TeeCommanMsg_Rotating :='Rotación: %d° Elevación: %d°';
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

  TeeCommanMsg_NormalLabel:='Arrastrar botón esq. para ampliar, der. para desplazar';
  TeeCommanMsg_NormalPieLabel:='Arrastrar Porción do Pastel para expandir.';

  TeeCommanMsg_PieExploding := 'Porción: %d Expandida: %d %%';

  TeeMsg_TriSurfaceLess:='O Número de puntos debe ser >= 4';
  TeeMsg_TriSurfaceAllColinear:='Todos os puntos estan alineados.';
  TeeMsg_TriSurfaceSimilar:='Puntos similares - non se poden calcular triángulos.';
  TeeMsg_GalleryTriSurface:='Sup. Triáng.';

  TeeMsg_AllSeries := 'Todas as Series';
  TeeMsg_Edit      := 'Editar';

  TeeMsg_GalleryFinancial    :='Financieiras';

  TeeMsg_CursorTool    :='Cursor';
  TeeMsg_DragMarksTool :='Arrastrar Marcas';
  TeeMsg_AxisArrowTool :='Flechas en Eixos';
  TeeMsg_DrawLineTool  :='Debuxar Líneas';
  TeeMsg_NearestTool   :='Punto máis cercano';
  TeeMsg_ColorBandTool :='Bandas de cor';
  TeeMsg_ColorLineTool :='Líneas de cor';
  TeeMsg_RotateTool    :='Rotar';
  TeeMsg_ImageTool     :='Imaxe';
  TeeMsg_MarksTipTool  :='Marcas';
  TeeMsg_AnnotationTool:='Anotación';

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
  TeeMsg_ActionEditHint         :='Editar Gráfico';
  TeeMsg_ActionEdit             :='&Editar...';
  TeeMsg_ActionCopyHint         :='Copiar o portapapeles';
  TeeMsg_ActionCopy             :='&Copiar';
  TeeMsg_ActionPrintHint        :='Previsualización do gráfico';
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
  TeeMsg_ActionSaveHint         :='Gardar Gráfico';
  TeeMsg_ActionSave             :='&Gardar...';

  TeeMsg_CandleBar              :='Barras';
  TeeMsg_CandleNoOpen           :='Sen Apertura';
  TeeMsg_CandleNoClose          :='Sen Peche';
  TeeMsg_NoLines                :='Sen Líneas';
  TeeMsg_NoHigh                 :='Sen valor Alto';
  TeeMsg_NoLow                  :='Sen valor Baixo';
  TeeMsg_ColorRange             :='Rango de Cor';
  TeeMsg_WireFrame              :='Alambres';
  TeeMsg_DotFrame               :='Puntos';
  TeeMsg_Positions              :='Posicions';
  TeeMsg_NoGrid                 :='Sen rella';
  TeeMsg_NoPoint                :='Sen punto';
  TeeMsg_NoLine                 :='Sen línea';
  TeeMsg_Labels                 :='Etiquetas';
  TeeMsg_NoCircle               :='Sen circulo';
  TeeMsg_Lines                  :='Líneas';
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
  TeeMsg_PageNumber           := 'Núm Páxina';
  TeeMsg_TextFile             := 'Archivos Texto';

  TeeMsg_Gradient             :='Gradiente';
  TeeMsg_WantToSave           :='¿Desea gardar %s?';

  TeeMsg_Property             :='Propiedad';
  TeeMsg_Value                :='Valor';
  TeeMsg_Yes                  :='Sí';
  TeeMsg_No                   :='No';
  TeeMsg_Image                :='(imagen)';

  TeeMsg_DragPoint            := 'Arrastrar Puntos';
  TeeMsg_OpportunityValues    := 'OpportunityValues';
  TeeMsg_QuoteValues          := 'QuoteValues';

  TeeMsg_View2D               :='2D';
  TeeMsg_Outline              :='Perfíl';

  TeeMsg_Stop                 :='Parar';
  TeeMsg_Execute              :='Executar !';
  TeeMsg_Themes               :='Temas';
  TeeMsg_LightTool            :='Iluminación 2D';
  TeeMsg_Current              :='Actual';
  TeeMsg_FunctionCorrelation  :='Correlación';
  TeeMsg_FunctionVariance     :='Varianza';
  TeeMsg_GalleryBubble3D      :='Burbuxa 3D';
  TeeMsg_GalleryHorizHistogram:='Horizontal'#13'Histograma';
  TeeMsg_FunctionPerimeter    :='Perímetro';
  TeeMsg_SurfaceNearestTool   :='Superfície mais cercana';
  TeeMsg_AxisScrollTool       :='Scroll do eixo';
  TeeMsg_RectangleTool        :='Rectángulo';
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
'POSITION=Posición'+NewLine+
'LEFT=Esquerda'+NewLine+
'TOP=Arriba'+NewLine+
'CUSTOM=Person.'+NewLine+
'PEN=Lápiz'+NewLine+
'PATTERN=Trama'+NewLine+
'SIZE=Tamaño'+NewLine+
'BEVEL=Marco'+NewLine+
'INVERTED=Invertido'+NewLine+
'INVERTED SCROLL=Desplaz. Invertido'+NewLine+
'BORDER=Borde'+NewLine+
'ORIGIN=Orixe'+NewLine+
'USE ORIGIN=Usar Orixe'+NewLine+
'AREA LINES=Líneas Area'+NewLine+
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
'HORIZ. LINE=Línea Horiz.'+NewLine+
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
'JOIN=Unión'+NewLine+
'AXIS INCREMENT=Incremento do Eixo'+NewLine+
'AXIS MAXIMUM AND MINIMUM=Máximo e Mínimo do Eixo'+NewLine+
'% BAR WIDTH=Ancho Barra %'+NewLine+
'% BAR OFFSET=Desplaz. Barra %'+NewLine+
'BAR SIDE MARGINS=Marxes Laterais'+NewLine+
'AUTO MARK POSITION=Posición Marcas Auto.'+NewLine+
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
'LINES=Líneas'+NewLine+
'UPPERCASE=Maiúsculas'+NewLine+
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
'CIRCLE=Círculo'+NewLine+
'3 DIMENSIONS=3 Dimensions'+NewLine+
'ROTATION=Rotación'+NewLine+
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
'DRAW BEHIND=Debuxar Detrás'+NewLine+
'RANGE=Rango'+NewLine+
'PALETTE=Paleta'+NewLine+
'STEPS=Pasos'+NewLine+
'GRID=Rella'+NewLine+
'GRID SIZE=Tamaño da Rella'+NewLine+
'ALLOW DRAG=Permite arrastrar'+NewLine+
'AUTOMATIC=Automático'+NewLine+
'LEVEL=Nivel'+NewLine+
'LEVELS POSITION=Posición Niveles'+NewLine+
'SNAP=Axustar'+NewLine+
'FOLLOW MOUSE=Seguir Ratón'+NewLine+
'TRANSPARENT=Transparente'+NewLine+
'ROUND FRAME=Marco Redondo'+NewLine+
'FRAME=Marco'+NewLine+
'START=Inicio'+NewLine+
'END=Final'+NewLine+
'MIDDLE=Medio'+NewLine+
'NO MIDDLE=Sen Medio'+NewLine+
'DIRECTION=Dirección'+NewLine+
'DATASOURCE=Orixe de Datos'+NewLine+
'AVAILABLE=Disponibles'+NewLine+
'SELECTED=Seleccionados'+NewLine+
'CALC=Calcular'+NewLine+
'GROUP BY=Agrupar por'+NewLine+
'OF=de'+NewLine+
'HOLE %=Buraco %'+NewLine+
'RESET POSITIONS=Posicions defecto'+NewLine+
'MOUSE BUTTON=Botón Ratón'+NewLine+
'ENABLE DRAWING=Permite Debuxar'+NewLine+
'ENABLE SELECT=Permite Seleccionar'+NewLine+
'ORTHOGONAL=Ortogonal'+NewLine+
'ANGLE=Angulo'+NewLine+
'ZOOM TEXT=Amplia Textos'+NewLine+
'PERSPECTIVE=Perspectiva'+NewLine+
'ZOOM=Ampliar'+NewLine+
'ELEVATION=Elevación'+NewLine+
'BEHIND=Detrás'+NewLine+
'AXES=Eixos'+NewLine+
'SCALES=Escalas'+NewLine+
'TITLE=Título'+NewLine+
'TICKS=Marcas'+NewLine+
'MINOR=Menores'+NewLine+
'CENTERED=Centrado'+NewLine+
'CENTER=Centro'+NewLine+
'PATTERN COLOR EDITOR=Editor de Trama'+NewLine+
'START VALUE=Valor Inicial'+NewLine+
'END VALUE=Valor Final'+NewLine+
'COLOR MODE=Modo de Cor'+NewLine+
'LINE MODE=Modo da Línea'+NewLine+
'HEIGHT 3D=Alto 3D'+NewLine+
'OUTLINE=Borde'+NewLine+
'PRINT PREVIEW=Imprimir'+NewLine+
'ANIMATED=Animado'+NewLine+
'ALLOW=Permitir'+NewLine+
'DASH=Líneas'+NewLine+
'DOT=Puntos'+NewLine+
'DASH DOT DOT=Línea Punto Punto'+NewLine+
'PALE=Suave'+NewLine+
'STRONG=Forte'+NewLine+
'WIDTH UNITS=Unidades'+NewLine+
'FOOT=Pie'+NewLine+
'SUBFOOT=Sub Pie'+NewLine+
'SUBTITLE=Subtítulo'+NewLine+
'LEGEND=Lenda'+NewLine+
'COLON=Dous puntos'+NewLine+
'AXIS ORIGIN=Orixe Eixo'+NewLine+
'UNITS=Unidades'+NewLine+
'PYRAMID=Pirámide'+NewLine+
'DIAMOND=Diamante'+NewLine+
'CUBE=Cubo'+NewLine+
'TRIANGLE=Triángulo'+NewLine+
'STAR=Estrela'+NewLine+
'SQUARE=Cadrado'+NewLine+
'DOWN TRIANGLE=Triángulo Invert.'+NewLine+
'SMALL DOT=Puntito'+NewLine+
'LOAD=Cargar'+NewLine+
'FILE=Archivo'+NewLine+
'RECTANGLE=Rectángulo'+NewLine+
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
'LINE=Línea'+NewLine+
'VERTICAL LINE=Línea Vertical'+NewLine+
'AXIS ARROWS=Flechas en Eixos'+NewLine+
'MARK TIPS=Suxerencias'+NewLine+
'DASH DOT=Línea Punto'+NewLine+
'COLOR BAND=Bandas de Cor'+NewLine+
'COLOR LINE=Linea de Cor'+NewLine+
'INVERT. TRIANGLE=Triángulo Invert.'+NewLine+
'INVERT. PYRAMID=Pirámide Invert.'+NewLine+
'INVERTED PYRAMID=Pirámide Invert.'+NewLine+
'SERIES DATASOURCE TEXT EDITOR=Editor de Orixe de Datos de Texto'+NewLine+
'SOLID=Sólido'+NewLine+
'WIREFRAME=Alambres'+NewLine+
'DOTFRAME=Puntos'+NewLine+
'SIDE BRUSH=Trama Lateral'+NewLine+
'SIDE=Al lado'+NewLine+
'SIDE ALL=Lateral'+NewLine+
'ROTATE=Rotar'+NewLine+
'SMOOTH PALETTE=Paleta suavizada'+NewLine+
'CHART TOOLS GALLERY=Galería de Ferramentas'+NewLine+
'ADD=Añadir'+NewLine+
'BORDER EDITOR=Editor de Borde'+NewLine+
'DRAWING MODE=Modo de Debuxo'+NewLine+
'CLOSE CIRCLE=Pechar Círculo'+NewLine+
'PICTURE=Imaxe'+NewLine+
'NATIVE=Nativo'+NewLine+
'DATA=Datos'+NewLine+
'KEEP ASPECT RATIO=Manter proporción'+NewLine+
'COPY=Copiar'+NewLine+
'SAVE=Guardar'+NewLine+
'SEND=Enviar'+NewLine+
'INCLUDE SERIES DATA=Incluir Datos de Series'+NewLine+
'FILE SIZE=Tamaño do Archivo'+NewLine+
'INCLUDE=Incluir'+NewLine+
'POINT INDEX=Indice de Puntos'+NewLine+
'POINT LABELS=Etiquetas de Puntos'+NewLine+
'DELIMITER=Delimitador'+NewLine+
'DEPTH=Profund.'+NewLine+
'COMPRESSION LEVEL=Nivel Compresión'+NewLine+
'COMPRESSION=Compresión'+NewLine+
'PATTERNS=Tramas'+NewLine+
'LABEL=Etiqueta'+NewLine+
'GROUP SLICES=Agrupar porciones'+NewLine+
'EXPLODE BIGGEST=Separar Porción'+NewLine+
'TOTAL ANGLE=Angulo Total'+NewLine+
'HORIZ. SIZE=Tamaño Horiz.'+NewLine+
'VERT. SIZE=Tamaño Vert.'+NewLine+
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
'DATABASE CHART=Gráfico con Base de Datos'+NewLine+
'NON DATABASE CHART=Gráfico sen Base de Datos'+NewLine+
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
'ALIGNMENT=Alineación'+NewLine+
'ADJUST FRAME=Axustar Marco'+NewLine+
'HORIZONTAL=Horizontal'+NewLine+
'VERTICAL=Vertical'+NewLine+
'VERTICAL POSITION=Posición Vertical'+NewLine+
'NUMBER=Número'+NewLine+
'LEVELS=Niveles'+NewLine+
'OVERLAP=Sobreponer'+NewLine+
'STACK 100%=Apilar 100%'+NewLine+
'MOVE=Mover'+NewLine+
'CLICK=Clic'+NewLine+
'DELAY=Retraso'+NewLine+
'DRAW LINE=Debuxar Línea'+NewLine+
'FUNCTIONS=Funcions'+NewLine+
'SOURCE SERIES=Series Orixe'+NewLine+
'ABOVE=Arriba'+NewLine+
'BELOW=Abaixo'+NewLine+
'Dif. Limit=Límite Dif.'+NewLine+
'WITHIN=Dentro'+NewLine+
'EXTENDED=Extendidas'+NewLine+
'STANDARD=Estandard'+NewLine+
'STATS=Estadística'+NewLine+
'FINANCIAL=Financieiras'+NewLine+
'OTHER=Outras'+NewLine+
'TEECHART GALLERY=Galería de Gráficos TeeChart'+NewLine+
'CONNECTING LINES=Líneas de Conexión'+NewLine+
'REDUCTION=Reducción'+NewLine+
'LIGHT=Luz'+NewLine+
'INTENSITY=Intensidade'+NewLine+
'FONT OUTLINES=Borde Fuentes'+NewLine+
'SMOOTH SHADING=Sombras suaves'+NewLine+
'AMBIENT LIGHT=Luz Ambiente'+NewLine+
'MOUSE ACTION=Acción do Ratón'+NewLine+
'CLOCKWISE=Segun horario'+NewLine+
'ANGLE INCREMENT=Incremento Angulo'+NewLine+
'RADIUS INCREMENT=Incremento Radio'+NewLine+
'PRINTER=Impresora'+NewLine+
'SETUP=Opcions'+NewLine+
'ORIENTATION=Orientación'+NewLine+
'PORTRAIT=Vertical'+NewLine+
'LANDSCAPE=Horizontal'+NewLine+
'MARGINS (%)=Marxes (%)'+NewLine+
'MARGINS=Marxes'+NewLine+
'DETAIL=Detalle'+NewLine+
'MORE=Más'+NewLine+
'PROPORTIONAL=Proporcional'+NewLine+
'VIEW MARGINS=Ver Marxes'+NewLine+
'RESET MARGINS=Márg. Defecto'+NewLine+
'PRINT=Imprimir'+NewLine+
'TEEPREVIEW EDITOR=Editor Impresión Preliminar'+NewLine+
'ALLOW MOVE=Permitir Mover'+NewLine+
'ALLOW RESIZE=Permitir Redimensionar'+NewLine+
'SHOW IMAGE=Ver Imaxe'+NewLine+
'DRAG IMAGE=Arrastrar Imaxe'+NewLine+
'AS BITMAP=Como mapa de bits'+NewLine+
'SIZE %=Tamaño %'+NewLine+
'FIELDS=Campos'+NewLine+
'SOURCE=Orixe'+NewLine+
'SEPARATOR=Separador'+NewLine+
'NUMBER OF HEADER LINES=Líneas de cabecera'+NewLine+
'COMMA=Coma'+NewLine+
'EDITING=Editando'+NewLine+
'TAB=Tabulación'+NewLine+
'SPACE=Espacio'+NewLine+
'ROUND RECTANGLE=Rectáng. Redondeado'+NewLine+
'BOTTOM=Abaixo'+NewLine+
'RIGHT=Dereita'+NewLine+
'C PEN=Lápiz C'+NewLine+
'R PEN=Lápiz R'+NewLine+
'C LABELS=Textos C'+NewLine+
'R LABELS=Textos R'+NewLine+
'MULTIPLE BAR=Barras Múltiples'+NewLine+
'MULTIPLE AREAS=Areas Múltiples'+NewLine+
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
'SHOW PREVIOUS BUTTON=Ver Botón Anterior'+NewLine+
'SHOW NEXT BUTTON=Ver Botón Seguinte'+NewLine+
'TRAILING DAYS=Ver outros Días'+NewLine+
'SHOW TODAY=Ver Hoxe'+NewLine+
'TRAILING=Outros Días'+NewLine+
'LOWERED=Afundido'+NewLine+
'RAISED=Elevado'+NewLine+
'HORIZ. OFFSET=Desplaz. Horiz.'+NewLine+
'VERT. OFFSET=Desplaz. Vert.'+NewLine+
'INNER=Dentro'+NewLine+
'LEN=Long.'+NewLine+
'AT LABELS ONLY=Sólo nas etiquetas'+NewLine+
'MAXIMUM=Máximo'+NewLine+
'MINIMUM=Mínimo'+NewLine+
'CHANGE=Cambiar'+NewLine+
'LOGARITHMIC=Logarítmico'+NewLine+
'LOG BASE=Base Log.'+NewLine+
'DESIRED INCREMENT=Incremento'+NewLine+
'(INCREMENT)=(Incremento)'+NewLine+
'MULTI-LINE=Multi-Línea'+NewLine+
'MULTI LINE=Multilínea'+NewLine+
'RESIZE CHART=Redim. Gráfico'+NewLine+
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
'DEFAULT ALIGNMENT=Alineación defecto'+NewLine+
'EXPONENTIAL=Exponencial'+NewLine+
'LABELS FORMAT=Formato Etiquetas'+NewLine+
'MIN. SEPARATION %=Min. Separación %'+NewLine+
'YEAR=Ano'+NewLine+
'MONTH=Mes'+NewLine+
'WEEK=Semana'+NewLine+
'WEEKDAY=Dia Laborable'+NewLine+
'MARK=Marcas'+NewLine+
'ROUND FIRST=Redondear primeira'+NewLine+
'LABEL ON AXIS=Etiqueta en eixo'+NewLine+
'COUNT=Número'+NewLine+
'POSITION %=Posición %'+NewLine+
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
'MINIMUM PIXELS=Mínimos pixels'+NewLine+
'ALLOW SCROLL=Permitir Desplaz.'+NewLine+
'SWAP=Cambiar'+NewLine+
'GRADIENT EDITOR=Editor de Gradiente'+NewLine+
'TEXT STYLE=Estilo do texto'+NewLine+
'DIVIDING LINES=Líneas de División'+NewLine+
'SYMBOLS=Símbolos'+NewLine+
'CHECK BOXES=Casillas'+#13

{$IFDEF LCL}
;  TeeGalicianLanguage.Text:=TeeGalicianLanguage.Text
{$ENDIF}

+
'FONT SERIES COLOR=Cor das Series'+NewLine+
'LEGEND STYLE=Estilo da Lenda'+NewLine+
'POINTS PER PAGE=Puntos por páxina'+NewLine+
'SCALE LAST PAGE=Escalar última páxina'+NewLine+
'CURRENT PAGE LEGEND=Lenda con páxina actual'+NewLine+
'BACKGROUND=Fondo'+NewLine+
'BACK IMAGE=Imaxe fondo'+NewLine+
'STRETCH=Axustar'+NewLine+
'TILE=Mosaico'+NewLine+
'BORDERS=Bordes'+NewLine+
'CALCULATE EVERY=Calcular cada'+NewLine+
'NUMBER OF POINTS=Número de puntos'+NewLine+
'RANGE OF VALUES=Rango de valores'+NewLine+
'FIRST=Primeiro'+NewLine+
'LAST=Ultimo'+NewLine+
'ALL POINTS=Todos os puntos'+NewLine+
'DATA SOURCE=Orixe de Datos'+NewLine+
'WALLS=Parede'+NewLine+
'PAGING=Páxina'+NewLine+
'CLONE=Duplicar'+NewLine+
'TITLES=Título'+NewLine+
'TOOLS=Ferramentas'+NewLine+
'EXPORT=Exportar'+NewLine+
'CHART=Gráfico'+NewLine+
'BACK=Fondo'+NewLine+
'LEFT AND RIGHT=Esq. e Dereita'+NewLine+
'SELECT A CHART STYLE=Seleccione tipo de Gráfico'+NewLine+
'SELECT A DATABASE TABLE=Seleccione unha Tabla'+NewLine+
'TABLE=Tabla'+NewLine+
'SELECT THE DESIRED FIELDS TO CHART=Seleccione os campos a graficar'+NewLine+
'SELECT A TEXT LABELS FIELD=Campo de etiquetas'+NewLine+
'CHOOSE THE DESIRED CHART TYPE=Seleccione o tipo dexesado'+NewLine+
'CHART PREVIEW=Visión Preliminar'+NewLine+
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
'HORIZ. ALIGNMENT=Alineación Horiz.'+NewLine+
'EXPORT CHART=Exportar Gráfico'+NewLine+
'BELOW %=Inferior a %'+NewLine+
'BELOW VALUE=Inferior a Valor'+NewLine+
'NEAREST POINT=Punto cercano'+NewLine+
'DRAG MARKS=Mover Marcas'+NewLine+
'TEECHART PRINT PREVIEW=Impresión Preliminar'+NewLine+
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
'FUNCTION=Función'+NewLine+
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
'FAST LINE=Línea Rápida'+NewLine+
'CANDLE=Vela'+NewLine+
'VOLUME=Volumen'+NewLine+
'HORIZ LINE=Línea Horiz.'+NewLine+
'SURFACE=Superfície'+NewLine+
'LEFT AXIS=Eixo Esquerdo'+NewLine+
'RIGHT AXIS=Eixo Dereito'+NewLine+
'TOP AXIS=Eixo Superior'+NewLine+
'BOTTOM AXIS=Eixo Inferior'+NewLine+
'CHANGE SERIES TITLE=Cambiar Título de Series'+NewLine+
'DELETE %S ?=Eliminar %s ?'+NewLine+
'DESIRED %S INCREMENT=Incremento %s deseado'+NewLine+
'INCORRECT VALUE. REASON: %S=Valor incorrecto. Razón: %s'+NewLine+
'FILLSAMPLEVALUES NUMVALUES MUST BE > 0=FillSampleValues. Número de valores debe ser > 0.'+NewLine+
'VISIT OUR WEB SITE !=Visite nuestra Web !'+NewLine+
'SHOW PAGE NUMBER=Ver Número de Páxina'+NewLine+
'PAGE NUMBER=Número de Páxina'+NewLine+
'PAGE %D OF %D=Páx. %d de %d'+NewLine+
'TEECHART LANGUAGES=Linguaxes de TeeChart'+NewLine+
'CHOOSE A LANGUAGE=Escolla un idioma'+NewLine+
'SELECT ALL=Seleccionar Todas'+NewLine+
'MOVE UP=Mover Arriba'+NewLine+
'MOVE DOWN=Mover Abaixo'+NewLine+
'DRAW ALL=Debuxar todo'+NewLine+
'TEXT FILE=Archivo de Texto'+NewLine+
'IMAG. SYMBOL=Símbolo Imax.'+NewLine+
'DRAG REPAINT=Repinta todo'+NewLine+
'NO LIMIT DRAG=Sen límites arrastre'+NewLine+
'PERIOD=Periodo'+NewLine+
'UP=Enriba'+NewLine+
'DOWN=Abaixo'+NewLine+
'SHADOW EDITOR=Editor de sombras'+NewLine+
'CALLOUT=Enlace'+NewLine+
'TEXT ALIGNMENT=Alineación do texto'+NewLine+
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
'BEVEL SIZE=Tamaño do bisel'+NewLine+
'CYLINDER=Cilindro'+NewLine+
'SLANT CUBE=Cubo inclinado'+NewLine+
'TICK LINES=Lineas ticks'+NewLine+
'% BAR DEPTH=% Profundidade da barra'+NewLine+
'DEVIATION=Desviación'+NewLine+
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
'LEFT TRIANGLE=Triángulo ezquerdo'+NewLine+
'RIGHT TRIANGLE=Triángulo dereito'+NewLine+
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
'APPEND ROW=Añadir línea'+NewLine+
'DELETE ROW=Borrar línea'+NewLine+
'TEXT FONT=Tipo do texto'+NewLine+
'SMOOTH=Suavizar'+NewLine+
'CHART THEME SELECTOR=Selector do tipo da gráfica'+NewLine+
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
'AXIS MAXIMUM=Eixo máximo'+NewLine+
'AXIS CENTER=Eixo centrado'+NewLine+
'AXIS MINIMUM=Eixo mínimo'+NewLine+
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
'COLOR EACH LINE=Corar cada línea'+NewLine+
'CASE SENSITIVE=Tipo sensitivo'+NewLine+
'SORT BY=Ordenar por'+NewLine+
'CALCULATION=Cálculo'+NewLine+
'GROUP=Grupo'+NewLine+
'DRAG STYLE=Estilo do arrastre'+NewLine+
'WEIGHT=Peso'+NewLine+
'EDIT LEGEND=Editar lenda'+NewLine+
'IGNORE NULLS=Ignorar nulos'+NewLine+
'NUMERIC FORMAT=Formato numérico'+NewLine+
'DATE TIME=Data e hora'+NewLine+
'GEOGRAPHIC=Xeográfico'+NewLine+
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
'FIXED POSITION=Posición fixa'+NewLine+
'DRAW STYLE=Estilo de dibuxo'+NewLine+
'POINTS=Pontos'+NewLine+
'NO CHECK BOXES=Caixa non'+NewLine+
'RADIO BUTTONS=Botón de elección'+NewLine+
'DEFAULT BORDER=Borde por defecto'+NewLine+
'SQUARED=Cuadriculado'+NewLine+
'SEPARATION=Separación'+NewLine+
'ROUND BORDER=Borde curvado'+NewLine+
'Z DATETIME=Data/hora z'+NewLine+
'SYMBOL=Simbolo'+NewLine+
'NUMBER OF SAMPLE VALUES=Número dos valores do exemplo'+NewLine+
'AUTO HIDE=Auto ocultar'+NewLine+
'DIF. LIMIT=Límite dif.'+NewLine+
'RESIZE PIXELS TOLERANCE=Tolerancia no cambio pixels'+NewLine+
'FULL REPAINT=Recheo total'+NewLine+
'END POINT=Ponto final'+NewLine+
'SINGLE=Único'+NewLine+
'REMOVE CUSTOM COLORS=Eliminar cores'+NewLine+
'GALLERY=Galería'+NewLine+
'INVERTED GRAY=Grís invertido'+NewLine+
'RAINBOW=Arcodavella'+NewLine+
'USE PALETTE MINIMUM=Usar paleta mínima'+NewLine+
'BAND 1=Banda 1'+NewLine+
'BAND 2=Banda 2'+NewLine+
'GRID 3D SERIES=Series de reixa 3D'+NewLine+
'TRANSPOSE NOW=Facer transpuesta agora'+NewLine+
'TEECHART LIGHTING=Iluminación TeeChart'+NewLine+
'FACTOR=Factor'+NewLine+
'LINEAR=Lineal'+NewLine+
'SPOTLIGHT=Punto daluz'+NewLine+
'PERIOD 1=Periodo 1'+NewLine+
'PERIOD 2=Periodo 2'+NewLine+
'PERIOD 3=Periodo 3'+NewLine+
'HISTOGRAM=Histograma'+NewLine+
'EXP. LINE=Línea exp.'+NewLine+
'MACD=MACD'+NewLine+
'SHAPE INDEX=Indice da sombra'+NewLine+
'CLOSED=Pechado'+NewLine+
'WEIGHTED=Peso'+NewLine+
'WEIGHTED BY INDEX=Peso por índice'+NewLine+
'DESIGN TIME OPTIONS=Opciones en tempo de diseño'+NewLine+
'LANGUAGE=Lenguaxe'+NewLine+
'CHART GALLERY=Galería de graficas'+NewLine+
'MODE=Modo'+NewLine+
'CHART EDITOR=Editor da grafica'+NewLine+
'REMEMBER SIZE=Lembrar tamaño'+NewLine+
'REMEMBER POSITION=Lembrar posición'+NewLine+
'TREE MODE=Modo árbore'+NewLine+
'RESET=Resetear'+NewLine+
'NEW CHART=Nova gráfica'+NewLine+
'DEFAULT THEME=Tema por defecto'+NewLine+
'TEECHART DEFAULT=TeeChart típico'+NewLine+
'CLASSIC=Clásico'+NewLine+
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
'BOX SIZE=Tamaño da caixa'+NewLine+
'REVERSAL AMOUNT=Cantidade de inversión'+NewLine+
'PERCENTAGE=Porcentaxe'+NewLine+
'COMPLETE R.M.S.=R.M.S. Completo'+NewLine+
'BUTTON=Botón'+NewLine+
'ALL=Todo'+NewLine+
'INITIAL DELAY=Pausa inicial'+NewLine+
'THUMB=Pulgar'+NewLine+
'AUTO-REPEAT=Auto repetición'+NewLine+
'BACK COLOR=Cor do fondo'+NewLine+
'HANDLES=Maneixadores'+NewLine+
'ALLOW RESIZE CHART=Permitir cambiar tamano'+NewLine+
'LOOP=Bucle'+NewLine+
'START AT MIN. VALUE=Empezar no valor mínimo'+NewLine+
'EXECUTE !=Executar'+NewLine+
'ONE WAY=Dirección única'+NewLine+
'SERIES 2=Series 2'+NewLine+
'DRAW BEHIND SERIES=Dibuxar tra-las series'+NewLine+
'WEB URL=Dirección Web'+NewLine+
'SELF STACK=Apilado propio'+NewLine+
'CELL=Celda'+NewLine+
'ROW=Fila'+NewLine+
'COLUMN=Columna'+NewLine+
'SIDE LINES=Lineas de límite'+NewLine+
'FAST BRUSH=Brocha rápida'+NewLine+
'SVG OPTIONS=Opciones SVG'+NewLine+
'TEXT ANTI-ALIAS=Suavizado do texto'+NewLine+
'CHART FROM TEMPLATE (*.TEE FILE)=Gráfica desde a plantilla (*.tee file)'+NewLine+
'THEME=Tema'+NewLine+
'OPEN TEECHART TEMPLATE FILE FROM=Abrir plantilla da gráfica desde'+NewLine+
'EXPORT DIALOG=Dialogo da exportación'+NewLine+
'BINARY=Binario'+NewLine+
'TEXT QUOTES=Comillas do texto'+NewLine+
'POINT COLORS=Cores do ponto'+NewLine+
'OUTLINE GRADIENT=Perfíl do gradiente'+NewLine+
'PERIMETER=Perímetro'+NewLine+
'BUSINESS=Comercial'+NewLine+
'CARIBE SUN=Sol caribeño'+NewLine+
'CLEAR DAY=Dia claro'+NewLine+
'DESERT=Deserto'+NewLine+
'FARM=Granxa'+NewLine+
'FUNKY=Funky'+NewLine+
'GOLF=Golf'+NewLine+
'HOT=Cálido'+NewLine+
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
'HIDE TRIANGLES=Ocultar triágulos'+NewLine+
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
