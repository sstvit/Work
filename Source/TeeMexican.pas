unit TeeMexican;
{$I TeeDefs.inc}

interface

uses
  Classes,
  {$IFDEF FMX}
  FMXTee.ProConstants
  {$ELSE}
  TeeProCo
  {$ENDIF};

Var TeeMexicanLanguage:TLanguageStrings=nil;

Procedure TeeSetMexican;
Procedure TeeCreateMexican;

implementation

uses
  SysUtils,
  {$IFDEF FMX}
  FMXTee.Constants
  {$ELSE}
  TeeConst
  {$ENDIF};

Procedure TeeMexicanConstants;
begin
  { TeeConst }
  TeeMsg_Copyright          :='© 1995-2021 por Steema Software';
  TeeMsg_LegendFirstValue   :='Valor de primera leyenda debe ser > 0';
  TeeMsg_LegendColorWidth   :='Ancho de Color de leyenda > 0%';
  TeeMsg_SeriesSetDataSource:='No hay Gráfico padre para validar DataSource';
  TeeMsg_SeriesInvDataSource:='DataSource no válido: %s';
  TeeMsg_AxisLogDateTime    :='Eje Fecha/Hora no puede ser Logarítmico';
  TeeMsg_AxisLogNotPositive :='Valores Min y Max de Eje Logarítmico deben ser >= 0';
  TeeMsg_AxisLabelSep       :='% Separación de etiquetas debe ser > 0';
  TeeMsg_AxisIncrementNeg   :='Incremento de eje debe ser >= 0';
  TeeMsg_AxisMinMax         :='Valor mínimo de eje debe ser <= Mínimo';
  TeeMsg_AxisMaxMin         :='Valor máximo de eje debe ser >= Mínimo';
  TeeMsg_AxisLogBase        :='Base de eje logarítmico debe ser >= 2';
  TeeMsg_MaxPointsPerPage   :='Número de puntos por página debe ser >= 0';
  TeeMsg_CircularSeries     :='No se permiten referencias circulares de series';

  TeeMsg_DefaultPercentOf   :='%s de %s';
  TeeMsg_DefaultPercentOf2  :='%s'+NewLine+'de %s';
  TeeMsg_DefPercentFormat   :='##0.## %';
  TeeMsg_DefValueFormat     :='#,##0.###';
  TeeMsg_DefLogValueFormat  :='#.0 "x10" E+0';
  TeeMsg_AxisTitle          :='Título Eje';
  TeeMsg_AxisLabels         :='Etiquetas Eje';
  TeeMsg_RefreshInterval    :='Intervalo de refresco debe estar entre 0 y 60';
  TeeMsg_SeriesParentNoSelf :='¡El Series.ParentChart no soy yo!';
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
  TeeMsg_GalleryFunctions   :='Funciones';

  TeeMsg_EditChart          :='E&ditar Gráfico...';
  TeeMsg_PrintPreview       :='&Previsualizar...';
  TeeMsg_ExportChart        :='E&xportar Gráfico...';
  TeeMsg_CustomAxes         :='Ejes Personalizados...';

  TeeMsg_InvalidEditorClass :='%s: Clase Editor no válida: %s';
  TeeMsg_MissingEditorClass :='%s: no tiene cuadro de edición';

  TeeMsg_GalleryArrow       :='Flecha';

  TeeMsg_ExpFinish          :='&Finalizar';
  TeeMsg_ExpNext            :='&Siguiente >';

  TeeMsg_GalleryGantt       :='Gantt';

  TeeMsg_GanttSample1       :='Diseño';
  TeeMsg_GanttSample2       :='Prototipo';
  TeeMsg_GanttSample3       :='Desarrollo';
  TeeMsg_GanttSample4       :='Ventas';
  TeeMsg_GanttSample5       :='Marketing';
  TeeMsg_GanttSample6       :='Testear';
  TeeMsg_GanttSample7       :='Manufac.';
  TeeMsg_GanttSample8       :='Debugando';
  TeeMsg_GanttSample9       :='Nueva Versión';
  TeeMsg_GanttSample10      :='Finanzas';

  TeeMsg_ChangeSeriesTitle  :='Cambiar Título de Series';
  TeeMsg_NewSeriesTitle     :='Nuevo Título de Serie:';
  TeeMsg_DateTime           :='Fecha/Hora';
  TeeMsg_TopAxis            :='Eje superior';
  TeeMsg_BottomAxis         :='Eje inferior';
  TeeMsg_LeftAxis           :='Eje izquierdo';
  TeeMsg_RightAxis          :='Eje derecho';

  TeeMsg_SureToDelete       :='¿Eliminar  %s?';
  TeeMsg_DateTimeFormat     :='For&mato Fecha/Hora:';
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
  TeeMsg_FunctionLow        :='Bajo';
  TeeMsg_FunctionAverage    :='Media';

  TeeMsg_GalleryShape       :='Forma';
  TeeMsg_GalleryBubble      :='Burbujas';
  TeeMsg_FunctionNone       :='Copiar';

  TeeMsg_None               :='(ninguno)';

  TeeMsg_PrivateDeclarations:='{ Declaraciones privadas }';
  TeeMsg_PublicDeclarations :='{ Declaraciones públicas }';

  TeeMsg_DefaultFontName    :=TeeMsg_DefaultEngFontName;

  TeeMsg_CheckPointerSize   :='Tamaño de puntero debe ser mayor que cero';

  tcAdditional              :='Additional';
  tcDControls               :='Data Controls';
  tcQReport                 :='QReport';

  TeeMsg_About              :='&Acerca de TeeChart...';

  TeeMsg_DataSet            :='Tabla/consulta';
  TeeMsg_AskDataSet         :='&Tabla/consulta:';

  TeeMsg_SingleRecord       :='Registro único';
  TeeMsg_AskDataSource      :='&Fuente de datos:';

  TeeMsg_Summary            :='Sumario';

  TeeMsg_FunctionPeriod     :='El periodo de la función debe ser >= 0';

  TeeMsg_TeeChartWizard     :='Asistente TeeChart';

  TeeMsg_ClearImage         :='Quita&r';
  TeeMsg_BrowseImage        :='&Abrir...';

  TeeMsg_WizardSureToClose  :='¿Está seguro de cerrar el Asistente TeeChart?';
  TeeMsg_FieldNotFound      :='El campo %s no existe';

  TeeMsg_DepthAxis          :='Eje Prof.';
  TeeMsg_PieOther           :='Otro';
  TeeMsg_ShapeGallery1      :='abc';
  TeeMsg_ShapeGallery2      :='123';
  TeeMsg_ValuesX            :='X';
  TeeMsg_ValuesY            :='Y';
  TeeMsg_ValuesPie          :='Pastel';
  TeeMsg_ValuesBar          :='Barra';
  TeeMsg_ValuesAngle        :='Angulo';
  TeeMsg_ValuesGanttStart   :='Comienzo';
  TeeMsg_ValuesGanttEnd     :='Fin';
  TeeMsg_ValuesGanttNextTask:='ProxTarea';
  TeeMsg_ValuesBubbleRadius :='Radio';
  TeeMsg_ValuesArrowEndX    :='Fin X';
  TeeMsg_ValuesArrowEndY    :='Fin Y';
  TeeMsg_Legend             :='Leyenda';
  TeeMsg_Title              :='Título';
  TeeMsg_Foot               :='Pie';
  TeeMsg_Period             :='Periodo';
  TeeMsg_PeriodRange        :='Rango Periodo';
  TeeMsg_CalcPeriod         :='Calcular %s cada:';
  TeeMsg_SmallDotsPen       :='Puntitos';

  TeeMsg_InvalidTeeFile     :='Gráfico no válido en archivo *.'+TeeMsg_TeeExtension;
  TeeMsg_WrongTeeFileFormat :='Formato de archivo *.'+TeeMsg_TeeExtension+' incorrecto.';
  TeeMsg_EmptyTeeFile       :='Archivo *.'+TeeMsg_TeeExtension+' vacio.';

  TeeMsg_ChartAxesCategoryName   := 'Ejes Gráfico';
  TeeMsg_ChartAxesCategoryDesc   := 'Propiedades y Eventos de Ejes';
  TeeMsg_ChartWallsCategoryName  := 'Paredes del Gráfico';
  TeeMsg_ChartWallsCategoryDesc  := 'Propiedades y Eventos de la pared del gráfico';
  TeeMsg_ChartTitlesCategoryName := 'Títulos del Gráfico';
  TeeMsg_ChartTitlesCategoryDesc := 'Eventos y propiedades del título del gráfico';
  TeeMsg_Chart3DCategoryName     := 'Gráfico 3D';
  TeeMsg_Chart3DCategoryDesc     := 'Propiedades y eventos del gráfico 3D';

  TeeMsg_CustomAxesEditor       :='Personalizado ';
  TeeMsg_Series                 :='Series';
  TeeMsg_SeriesList             :='Series...';

  TeeMsg_PageOfPages            :='Página %d de %d';
  TeeMsg_FileSize               :='%d bytes';

  TeeMsg_First  :='Primero';
  TeeMsg_Prior  :='Anterior';
  TeeMsg_Next   :='Siguiente';
  TeeMsg_Last   :='Último';
  TeeMsg_Insert :='Insertar';
  TeeMsg_Delete :='Eliminar';
  TeeMsg_Edit   :='Editar';
  TeeMsg_Post   :='Guardar';
  TeeMsg_Cancel :='Cancelar';

  TeeMsg_All    :='(todas)'; {las series}
  TeeMsg_Index  :='Indice';
  TeeMsg_Text   :='Texto';

  TeeMsg_AsBMP        :='como &Bitmap';
  TeeMsg_BMPFilter    :='Bitmaps (*.bmp)|*.bmp';
  TeeMsg_AsEMF        :='como &Metafile';
  TeeMsg_EMFFilter    :='Metafiles mejorados (*.emf)|*.emf|Metafiles (*.wmf)|*.wmf';
  TeeMsg_ExportPanelNotSet := 'La propiedad Panel no está asignada.';

  TeeMsg_Normal    :='Normal';
  TeeMsg_NoBorder  :='Sin Borde';
  TeeMsg_Dotted    :='Puntos';
  TeeMsg_Colors    :='Colores';
  TeeMsg_Filled    :='Relleno';
  TeeMsg_Marks     :='Marcas';
  TeeMsg_Stairs    :='Escaleras';
  TeeMsg_Points    :='Puntos';
  TeeMsg_Height    :='Altura';
  TeeMsg_Hollow    :='Hueco';
  TeeMsg_Point2D   :='Punto 2D';
  TeeMsg_Triangle  :='Triángulos';
  TeeMsg_Star      :='Estrella';
  TeeMsg_Circle    :='Circulo';
  TeeMsg_DownTri   :='Tri. Bajo';
  TeeMsg_Cross     :='Cruz';
  TeeMsg_Diamond   :='Diamante';
  TeeMsg_NoLines   :='Sin líneas';
  TeeMsg_Stack100  :='Apilado 100%';
  TeeMsg_Pyramid   :='Pirámide';
  TeeMsg_Ellipse   :='Elipse';
  TeeMsg_InvPyramid:='Pirámide Inv.';
  TeeMsg_Sides     :='Caras';
  TeeMsg_SideAll   :='Todas las caras';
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

  TeeMsg_CanNotFindTempPath    :='No se puede localizar la carpeta Temp';
  TeeMsg_CanNotCreateTempChart :='No se puede crear archivo Temp';
  TeeMsg_CanNotEmailChart      :='No se puede enviar Gráfico por correo elec. Error Mapi: %d';

  TeeMsg_SeriesDelete :='Borrar Series: Indice de Series fuera de límites %d (0 a %d).';

  TeeMsg_AskLanguage  :='&Lenguaje...';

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
  TeeMsg_GalleryViolin      :='Violin';
  TeeMsg_GalleryWaterFall   :='Caida de Agua';
  TeeMsg_GalleryWindRose    :='Rosa de Vientos';
  TeeMsg_GalleryClock       :='Reloj';
  TeeMsg_GalleryColorGrid   :='Rejilla de Color';
  TeeMsg_GalleryBoxPlot     :='Esquema Vertical';
  TeeMsg_GalleryHorizBoxPlot:='Esquema Horizontal';
  TeeMsg_GalleryBarJoin     :='Union de Barras';
  TeeMsg_GallerySmith       :='Smith';
  TeeMsg_GalleryPyramid     :='Pirámide';
  TeeMsg_GalleryMap         :='Mapa';

  TeeMsg_PolyDegreeRange     :='El grado polinomial debe estar entre 1 y 20';
  TeeMsg_AnswerVectorIndex   :='El índice de matriz de vectores debe estar entre 1 y %d';
  TeeMsg_FittingError        :='No es posible calcular el ajuste';
  TeeMsg_PeriodRange         :='El periodo debe ser >= 0';
  TeeMsg_ExpAverageWeight    :='Peso de Promedio Exp. debe estar entre 0 y 1';
  TeeMsg_GalleryErrorBar     :='Barras de Error';
  TeeMsg_GalleryError        :='Error';
  TeeMsg_GalleryHighLow      :='Alto-Bajo';
  TeeMsg_FunctionMomentum    :='Momento';
  TeeMsg_FunctionMomentumDiv :='Mom. División';
  TeeMsg_FunctionExpAverage  :='Promedio Exp.';
  TeeMsg_FunctionMovingAverage:='Media Móvil';
  TeeMsg_FunctionExpMovAve   :='Media Móvil Exp.';
  TeeMsg_FunctionRSI         :='R.S.I.';
  TeeMsg_FunctionCurveFitting:='Ajuste a Curva';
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
  TeeMsg_SaveChart           :='Guardar TeeChart...';
  TeeMsg_TeeFiles            :='Archivos TeeChart Pro';

  TeeMsg_GallerySamples      :='Otras';
  TeeMsg_GalleryStats        :='Estadísticas';

  TeeMsg_CannotFindEditor    :='No puedo localizar el formulario %s';

  TeeMsg_CannotLoadChartFromURL:='Código de error: %d descargando gráfico de Web: %s';
  TeeMsg_CannotLoadSeriesDataFromURL:='Código de error: %d descargando datos de series de Web: %s';

  TeeMsg_Test                :='Test...';

  TeeMsg_ValuesDate          :='Fecha';
  TeeMsg_ValuesOpen          :='Apertura';
  TeeMsg_ValuesHigh          :='Alto';
  TeeMsg_ValuesLow           :='Bajo';
  TeeMsg_ValuesClose         :='Cierre';
  TeeMsg_ValuesOffset        :='Desplazar';
  TeeMsg_ValuesStdError      :='Error Est.';

  TeeMsg_Grid3D              :='Rejilla3D';

  TeeMsg_LowBezierPoints     :='Número de puntos Bezier debe ser > 1';

  { TeeCommander component... }

  TeeCommanMsg_Normal   :='Normal';
  TeeCommanMsg_Edit     :='Editar';
  TeeCommanMsg_Print    :='Imprimir';
  TeeCommanMsg_Copy     :='Copiar';
  TeeCommanMsg_Save     :='Guardar';
  TeeCommanMsg_3D       :='3D';

  TeeCommanMsg_Rotating :='Rotación: %d° Elevación: %d°';
  TeeCommanMsg_Rotate   :='Rotar';

  TeeCommanMsg_Moving   :='Desp.Horiz.: %d Desp.Vert.: %d';
  TeeCommanMsg_Move     :='Mover';

  TeeCommanMsg_Zooming  :='Ampliar: %d %%';
  TeeCommanMsg_Zoom     :='Ampliar';

  TeeCommanMsg_Depthing :='3D: %d %%';
  TeeCommanMsg_Depth    :='Profundidad';

  TeeCommanMsg_Chart    :='Chart';
  TeeCommanMsg_Panel    :='Panel';

  TeeCommanMsg_RotateLabel:='Arrastrar %s para Rotar';
  TeeCommanMsg_MoveLabel  :='Arrastrar %s para Mover';
  TeeCommanMsg_ZoomLabel  :='Arrastrar %s para Zoom';
  TeeCommanMsg_DepthLabel :='Arrastrar %s para Profundidad 3D';

  TeeCommanMsg_NormalLabel:='Arrastrar botón izq. para ampliar, der. para desplazar';
  TeeCommanMsg_NormalPieLabel:='Arrastrar Porción de Pastel para expandir.';

  TeeCommanMsg_PieExploding := 'Porción: %d Expandida: %d %%';

  TeeMsg_TriSurfaceLess:='Número de puntos debe ser >= 4';
  TeeMsg_TriSurfaceAllColinear:='Todos los puntos estan alineados.';
  TeeMsg_TriSurfaceSimilar:='Puntos similares - no se pueden calcular triángulos.';
  TeeMsg_GalleryTriSurface:='Sup. Triáng.';

  TeeMsg_AllSeries := 'Todas las Series';
  TeeMsg_Edit      := 'Editar';

  TeeMsg_GalleryFinancial    :='Financieras';

  TeeMsg_CursorTool    :='Cursor';
  TeeMsg_DragMarksTool :='Arrastrar Marcas';
  TeeMsg_AxisArrowTool :='Flechas en Ejes';
  TeeMsg_DrawLineTool  :='Dibujar Líneas';
  TeeMsg_NearestTool   :='Punto más cercano';
  TeeMsg_ColorBandTool :='Bandas de color';
  TeeMsg_ColorLineTool :='Líneas de color';
  TeeMsg_RotateTool    :='Rotar';
  TeeMsg_ImageTool     :='Imagen';
  TeeMsg_MarksTipTool  :='Marcas';
  TeeMsg_AnnotationTool:='Anotación';

  TeeMsg_CantDeleteAncestor  :='No puedo eliminar componente heredado. (Ancestor)';

  TeeMsg_Load            :='Cargar...';
  TeeMsg_NoSeriesSelected:='No hay Series seleccionadas';

  { TeeChart Actions }
  TeeMsg_CategoryChartActions  :='Chart';
  TeeMsg_CategorySeriesActions :='Chart Series';

  TeeMsg_Action3D               :='&3D';
  TeeMsg_Action3DHint           :='Intercambiar 2D / 3D';
  TeeMsg_ActionSeriesActive     :='&Activo';
  TeeMsg_ActionSeriesActiveHint :='Mostrar / Ocultar Series';
  TeeMsg_ActionEditHint         :='Editar Gráfico';
  TeeMsg_ActionEdit             :='&Editar...';
  TeeMsg_ActionCopyHint         :='Copiar al portapapeles';
  TeeMsg_ActionCopy             :='&Copiar';
  TeeMsg_ActionPrintHint        :='Previsualización de gráfico';
  TeeMsg_ActionPrint            :='&Imprimir...';
  TeeMsg_ActionAxesHint         :='Mostrar / Ocultar Ejes';
  TeeMsg_ActionAxes             :='&Ejes';
  TeeMsg_ActionGridsHint        :='Mostrar / Ocultar rejilla';
  TeeMsg_ActionGrids            :='&Rejillas';
  TeeMsg_ActionLegendHint       :='Mostrar / Ocultar leyenda';
  TeeMsg_ActionLegend           :='&Leyenda';
  TeeMsg_ActionSeriesEditHint   :='Editar Series';
  TeeMsg_ActionSeriesMarksHint  :='Mostrar / Ocultar marcas de series';
  TeeMsg_ActionSeriesMarks      :='&Marcas';
  TeeMsg_ActionSaveHint         :='Guardar Gráfico';
  TeeMsg_ActionSave             :='&Guardar...';

  TeeMsg_CandleBar              :='Barras';
  TeeMsg_CandleNoOpen           :='Sin Apertura';
  TeeMsg_CandleNoClose          :='Sin Cierre';
  TeeMsg_NoLines                :='Sin Líneas';
  TeeMsg_NoHigh                 :='Sin valor Alto';
  TeeMsg_NoLow                  :='Sin valor Bajo';
  TeeMsg_ColorRange             :='Rango de Color';
  TeeMsg_WireFrame              :='Alambres';
  TeeMsg_DotFrame               :='Puntos';
  TeeMsg_Positions              :='Posiciones';
  TeeMsg_NoGrid                 :='Sin rejilla';
  TeeMsg_NoPoint                :='Sin punto';
  TeeMsg_NoLine                 :='Sin línea';
  TeeMsg_Labels                 :='Etiquetas';
  TeeMsg_NoCircle               :='Sin circulo';
  TeeMsg_Lines                  :='Líneas';
  TeeMsg_Border                 :='Borde';

  TeeMsg_SmithResistance      :='Resistencia';
  TeeMsg_SmithReactance       :='Reactancia';

  TeeMsg_Column  :='Columna';

  TeeMsg_Separator            :='Separador';
  TeeMsg_FunnelSegment        :='Segmento ';
  TeeMsg_FunnelSeries         :='Embudo';
  TeeMsg_FunnelPercent        :='0.00 %';
  TeeMsg_FunnelExceed         :='Rebasar cuota';
  TeeMsg_FunnelWithin         :=' entre cuota';
  TeeMsg_FunnelBelow          :=' o debajo de cuota';
  TeeMsg_CalendarSeries       :='Calendario';
  TeeMsg_DeltaPointSeries     :='Tendencias';
  TeeMsg_ImagePointSeries     :='Imagen Punto';
  TeeMsg_ImageBarSeries       :='Imagen Barra';
  TeeMsg_SeriesTextFieldZero  :='SeriesText: El campo debe ser mayor que zero.';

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

  TeeMsg_Origin               := 'Origen';
  TeeMsg_Transparency         := 'Transparencia';
  TeeMsg_Box                  := 'Caja';
  TeeMsg_ExtrOut              := 'ExtrOut';
  TeeMsg_MildOut              := 'MildOut';
  TeeMsg_PageNumber           := 'Núm Página';
  TeeMsg_TextFile             := 'Archivos Texto';

  TeeMsg_Gradient             :='Gradiente';
  TeeMsg_WantToSave           :='¿Desea guardar %s?';

  TeeMsg_Property            :='Propiedad';
  TeeMsg_Value               :='Valor';
  TeeMsg_Yes                 :='Sí';
  TeeMsg_No                  :='No';
  TeeMsg_Image                :='(imagen)';

  TeeMsg_DragPoint            :='Arrastrar Puntos';
  TeeMsg_OpportunityValues    :='OpportunityValues';
  TeeMsg_QuoteValues          :='QuoteValues';

  {$IFDEF TEEOCX}
  TeeMsg_ActiveXVersion      := 'Versión ActiveX ' + AXVer;
  TeeMsg_ActiveXCannotImport := 'No se puede importar TeeChart desde %s';
  TeeMsg_ActiveXVerbPrint    := 'Vista &Preliminar...';
  TeeMsg_ActiveXVerbExport   := 'E&xportar...';
  TeeMsg_ActiveXVerbImport   := '&Importar...';
  TeeMsg_ActiveXVerbHelp     := 'Ayu&da...';
  TeeMsg_ActiveXVerbAbout    := '&Acerca de TeeChart...';
  TeeMsg_ActiveXError        := 'TeeChart: Codigo error: %d downloading: %s';
  TeeMsg_DatasourceError     := 'El Datsource no es una Series o Recordset';
  TeeMsg_SeriesTextSrcError  := 'Tipo de Series invalido';
  TeeMsg_AxisTextSrcError    := 'Tipo de Eje invalido';
  TeeMsg_DelSeriesDatasource := '¿Esta seguro que quiere borrar %s ?';
  TeeMsg_OCXNoPrinter        := 'No hay una ninguna impresora instalada por omissión';
  TeeMsg_ActiveXPictureNotValid:='Imagen no valida';
  {$ENDIF}

  TeeMsg_AsPDF            :='como &PDF';
  TeeMsg_PDFFilter        :='Archivos PDF (*.pdf)|*.pdf';
  TeeMsg_AsPS             :='como PostScript';
  TeeMsg_PSFilter         :='Archivos PostScript (*.eps)|*.eps';
  TeeMsg_GalleryHorizArea :='Area'#13'Horizontal';
  TeeMsg_SelfStack        :='Apilado él mismo';
  TeeMsg_DarkPen          :='Borde oscuro';
  TeeMsg_SelectFolder     :='Seleccione carpeta base datos';
  TeeMsg_BDEAlias         :='&Alias:';
  TeeMsg_ADOConnection    :='&Conexión:';

  TeeMsg_FunctionSmooth       :='Suavizado';
  TeeMsg_FunctionCross        :='Puntos de corte';
  TeeMsg_GridTranspose        :='Invertir matriz 3D';
  TeeMsg_FunctionCompress     :='Compresión';
  TeeMsg_ExtraLegendTool      :='Leyenda Extra';
  TeeMsg_FunctionCLV          :='Close Location'#13'Value';
  TeeMsg_FunctionOBV          :='On Balance'#13'Volume';
  TeeMsg_FunctionCCI          :='Commodity'#13'Channel Index';
  TeeMsg_FunctionPVO          :='Volume'#13'Oscillator';
  TeeMsg_SeriesAnimTool       :='Animación de Series';
  TeeMsg_GalleryPointFigure   :='Punto y Figura';
  TeeMsg_Up                   :='Arriba';
  TeeMsg_Down                 :='Abajo';
  TeeMsg_GanttTool            :='Arrastre Gantt';
  TeeMsg_XMLFile              :='Archivo XML';
  TeeMsg_GridBandTool         :='Bandas de rejilla';
  TeeMsg_FunctionPerf         :='Rendimiento';
  TeeMsg_GalleryGauge         :='Indicador';
  TeeMsg_GalleryGauges        :='Indicadores';
  TeeMsg_GalleryVector3D      :='Vector 3D';
  TeeMsg_Gallery3D            :='3D';
  TeeMsg_GalleryTower         :='Torre';
  TeeMsg_SingleColor          :='Un solo color';
  TeeMsg_Cover                :='Cubierta';
  TeeMsg_Cone                 :='Cono';
  TeeMsg_PieTool              :='Porciones Pastel';
end;

Procedure TeeCreateMexican;
begin
  if not Assigned(TeeMexicanLanguage) then
  begin
    TeeMexicanLanguage:=TLanguageStrings.Create;
    TeeMexicanLanguage.Text:=

'LABELS=Textos'+NewLine+
'DATASET=Tabla'+NewLine+
'ALL RIGHTS RESERVED.=Todos los Derechos Reservados.'+NewLine+
'APPLY=Aplicar'+NewLine+
'CLOSE=Cerrar'+NewLine+
'OK=Aceptar'+NewLine+
'OPTIONS=Opciones'+NewLine+
'FORMAT=Formato'+NewLine+
'TEXT=Texto'+NewLine+
'GRADIENT=Gradiente'+NewLine+
'SHADOW=Sombra'+NewLine+
'POSITION=Posición'+NewLine+
'LEFT=Izquierda'+NewLine+
'TOP=Arriba'+NewLine+
'CUSTOM=Person.'+NewLine+
'PEN=Lápiz'+NewLine+
'PATTERN=Trama'+NewLine+
'SIZE=Tamaño'+NewLine+
'BEVEL=Marco'+NewLine+
'INVERTED=Invertido'+NewLine+
'INVERTED SCROLL=Desplaz. Invertido'+NewLine+
'BORDER=Borde'+NewLine+
'ORIGIN=Origen'+NewLine+
'USE ORIGIN=Usar Origen'+NewLine+
'AREA LINES=Líneas Area'+NewLine+
'AREA=Area'+NewLine+
'COLOR=Color'+NewLine+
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
'LABEL AND PERCENT=Etiqueta y Porcentaje'+NewLine+
'LABEL AND VALUE=Etiqueta y Valor'+NewLine+
'LABEL AND PERCENT TOTAL=Etiqueta Porc. Total'+NewLine+
'PERCENT TOTAL=Total Porcentaje'+NewLine+
'MSEC.=msec.'+NewLine+
'SUBTRACT=Restar'+NewLine+
'MULTIPLY=Multiplicar'+NewLine+
'DIVIDE=Dividir'+NewLine+
'STAIRS=Escaleras'+NewLine+
'MOMENTUM=Momento'+NewLine+
'AVERAGE=Media'+NewLine+
'XML=XML'+NewLine+
'HTML TABLE=Tabla HTML'+NewLine+
'EXCEL=Excel'+NewLine+
'NONE=Ninguno'+NewLine+
'(NONE)=Ninguna'+NewLine+
'WIDTH=Ancho'+NewLine+
'HEIGHT=Alto'+NewLine+
'COLOR EACH=Colorea Cada'+NewLine+
'STACK=Apilar'+NewLine+
'STACKED=Apilado'+NewLine+
'STACKED 100%=Apilado 100%'+NewLine+
'AXIS=Eje'+NewLine+
'LENGTH=Longitud'+NewLine+
'CANCEL=Cancelar'+NewLine+
'SCROLL=Desplazamiento'+NewLine+
'INCREMENT=Incremento'+NewLine+
'VALUE=Valor'+NewLine+
'STYLE=Estilo'+NewLine+
'JOIN=Unión'+NewLine+
'AXIS INCREMENT=Incremento de Eje'+NewLine+
'AXIS MAXIMUM AND MINIMUM=Máximo y Mínimo de Eje'+NewLine+
'% BAR WIDTH=Ancho Barra %'+NewLine+
'% BAR OFFSET=Desplaz. Barra %'+NewLine+
'BAR SIDE MARGINS=Márgenes Laterales'+NewLine+
'AUTO MARK POSITION=Posición Marcas Auto.'+NewLine+
'DARK BAR 3D SIDES=Lados Barra Oscuros'+NewLine+
'MONOCHROME=Monocromo'+NewLine+
'COLORS=Colores'+NewLine+
'DEFAULT=Defecto'+NewLine+
'MEDIAN=Mediana'+NewLine+
'IMAGE=Imagen'+NewLine+
'DAYS=Dias'+NewLine+
'WEEKDAYS=Laborables'+NewLine+
'TODAY=Hoy'+NewLine+
'SUNDAY=Domingo'+NewLine+
'MONTHS=Meses'+NewLine+
'LINES=Líneas'+NewLine+
'UPPERCASE=Mayúsculas'+NewLine+
'STICK=Candle'+NewLine+
'CANDLE WIDTH=Ancho Candle'+NewLine+
'BAR=Barra'+NewLine+
'OPEN CLOSE=Aper. Cierre'+NewLine+
'DRAW 3D=Dibujar 3D'+NewLine+
'DARK 3D=Oscuro 3D'+NewLine+
'SHOW OPEN=Ver Apertura'+NewLine+
'SHOW CLOSE=Ver Cierre'+NewLine+
'UP CLOSE=Cierre Arriba'+NewLine+
'DOWN CLOSE=Cierre Abajo'+NewLine+
'CIRCLED=Circular'+NewLine+
'CIRCLE=Círculo'+NewLine+
'3 DIMENSIONS=3 Dimensiones'+NewLine+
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
'DRAW BEHIND=Dibujar Detrás'+NewLine+
'RANGE=Rango'+NewLine+
'PALETTE=Paleta'+NewLine+
'STEPS=Pasos'+NewLine+
'GRID=Rejilla'+NewLine+
'GRID SIZE=Tamaño Rejilla'+NewLine+
'ALLOW DRAG=Permite arrastrar'+NewLine+
'AUTOMATIC=Automático'+NewLine+
'LEVEL=Nivel'+NewLine+
'LEVELS POSITION=Posición Niveles'+NewLine+
'SNAP=Ajustar'+NewLine+
'FOLLOW MOUSE=Seguir Ratón'+NewLine+
'TRANSPARENT=Transparente'+NewLine+
'ROUND FRAME=Marco Redondo'+NewLine+
'FRAME=Marco'+NewLine+
'START=Inicio'+NewLine+
'END=Final'+NewLine+
'MIDDLE=Medio'+NewLine+
'NO MIDDLE=Sin Medio'+NewLine+
'DIRECTION=Dirección'+NewLine+
'DATASOURCE=Origen de Datos'+NewLine+
'AVAILABLE=Disponibles'+NewLine+
'SELECTED=Seleccionados'+NewLine+
'CALC=Calcular'+NewLine+
'GROUP BY=Agrupar por'+NewLine+
'OF=de'+NewLine+
'HOLE %=Agujero %'+NewLine+
'RESET POSITIONS=Posiciones defecto'+NewLine+
'MOUSE BUTTON=Botón Ratón'+NewLine+
'ENABLE DRAWING=Permite Dibujar'+NewLine+
'ENABLE SELECT=Permite Seleccionar'+NewLine+
'ORTHOGONAL=Ortogonal'+NewLine+
'ANGLE=Angulo'+NewLine+
'ZOOM TEXT=Amplia Textos'+NewLine+
'PERSPECTIVE=Perspectiva'+NewLine+
'ZOOM=Ampliar'+NewLine+
'ELEVATION=Elevación'+NewLine+
'BEHIND=Detrás'+NewLine+
'AXES=Ejes'+NewLine+
'SCALES=Escalas'+NewLine+
'TITLE=Título'+NewLine+
'TICKS=Marcas'+NewLine+
'MINOR=Menores'+NewLine+
'CENTERED=Centrado'+NewLine+
'CENTER=Centro'+NewLine+
'PATTERN COLOR EDITOR=Editor de Trama'+NewLine+
'START VALUE=Valor Inicial'+NewLine+
'END VALUE=Valor Final'+NewLine+
'COLOR MODE=Modo de Color'+NewLine+
'LINE MODE=Modo de Línea'+NewLine+
'HEIGHT 3D=Alto 3D'+NewLine+
'OUTLINE=Borde'+NewLine+
'PRINT PREVIEW=Imprimir'+NewLine+
'ANIMATED=Animado'+NewLine+
'ALLOW=Permitir'+NewLine+
'DASH=Líneas'+NewLine+
'DOT=Puntos'+NewLine+
'DASH DOT DOT=Línea Punto Punto'+NewLine+
'PALE=Suave'+NewLine+
'STRONG=Fuerte'+NewLine+
'WIDTH UNITS=Unidades'+NewLine+
'FOOT=Pie'+NewLine+
'SUBFOOT=Sub Pie'+NewLine+
'SUBTITLE=Subtítulo'+NewLine+
'LEGEND=Leyenda'+NewLine+
'COLON=Dos puntos'+NewLine+
'AXIS ORIGIN=Origen Eje'+NewLine+
'UNITS=Unidades'+NewLine+
'PYRAMID=Pirámide'+NewLine+
'DIAMOND=Diamante'+NewLine+
'CUBE=Cubo'+NewLine+
'TRIANGLE=Triángulo'+NewLine+
'STAR=Estrella'+NewLine+
'SQUARE=Cuadrado'+NewLine+
'DOWN TRIANGLE=Triángulo Invert.'+NewLine+
'SMALL DOT=Puntito'+NewLine+
'LOAD=Cargar'+NewLine+
'FILE=Archivo'+NewLine+
'RECTANGLE=Rectángulo'+NewLine+
'HEADER=Cabecera'+NewLine+
'CLEAR=Borrar'+NewLine+
'ONE HOUR=Una Hora'+NewLine+
'ONE YEAR=Un Año'+NewLine+
'ELLIPSE=Elipse'+NewLine+
'CONE=Cono'+NewLine+
'ARROW=Flecha'+NewLine+
'CYLLINDER=Cilindro'+NewLine+
'TIME=Hora'+NewLine+
'BRUSH=Trama'+NewLine+
'LINE=Línea'+NewLine+
'VERTICAL LINE=Línea Vertical'+NewLine+
'AXIS ARROWS=Flechas en Ejes'+NewLine+
'MARK TIPS=Sugerencias'+NewLine+
'DASH DOT=Línea Punto'+NewLine+
'COLOR BAND=Bandas de Color'+NewLine+
'COLOR LINE=Linea de Color'+NewLine+
'INVERT. TRIANGLE=Triángulo Invert.'+NewLine+
'INVERT. PYRAMID=Pirámide Invert.'+NewLine+
'INVERTED PYRAMID=Pirámide Invert.'+NewLine+
'SERIES DATASOURCE TEXT EDITOR=Editor de Origen de Datos de Texto'+NewLine+
'SOLID=Sólido'+NewLine+
'WIREFRAME=Alambres'+NewLine+
'DOTFRAME=Puntos'+NewLine+
'SIDE BRUSH=Trama Lateral'+NewLine+
'SIDE=Al lado'+NewLine+
'SIDE ALL=Lateral'+NewLine+
'ROTATE=Rotar'+NewLine+
'SMOOTH PALETTE=Paleta suavizada'+NewLine+
'CHART TOOLS GALLERY=Galería de Herramientas'+NewLine+
'ADD=Añadir'+NewLine+
'BORDER EDITOR=Editor de Borde'+NewLine+
'DRAWING MODE=Modo de Dibujo'+NewLine+
'CLOSE CIRCLE=Cerrar Círculo'+NewLine+
'PICTURE=Imagen'+NewLine+
'NATIVE=Nativo'+NewLine+
'DATA=Datos'+NewLine+
'KEEP ASPECT RATIO=Mantener proporción'+NewLine+
'COPY=Copiar'+NewLine+
'SAVE=Guardar'+NewLine+
'SEND=Enviar'+NewLine+
'INCLUDE SERIES DATA=Incluir Datos de Series'+NewLine+
'FILE SIZE=Tamaño del Archivo'+NewLine+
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
'INFLATE MARGINS=Ampliar Márgenes'+NewLine+
'QUALITY=Calidad'+NewLine+
'SPEED=Velocidad'+NewLine+
'% QUALITY=% Calidad'+NewLine+
'GRAY SCALE=Escala de Grises'+NewLine+
'PERFORMANCE=Mejor'+NewLine+
'BROWSE=Seleccionar'+NewLine+
'TILED=Mosaico'+NewLine+
'HIGH=Alto'+NewLine+
'LOW=Bajo'+NewLine+
'DATABASE CHART=Gráfico con Base de Datos'+NewLine+
'NON DATABASE CHART=Gráfico sin Base de Datos'+NewLine+
'HELP=Ayuda'+NewLine+
'NEXT >=Siguiente >'+NewLine+
'< BACK=< Anterior'+NewLine+
'TEECHART WIZARD=Asistente de TeeChart'+NewLine+
'PERCENT=Porcentual'+NewLine+
'PIXELS=Pixels'+NewLine+
'ERROR WIDTH=Ancho Error'+NewLine+
'ENHANCED=Mejorado'+NewLine+
'VISIBLE WALLS=Ver Paredes'+NewLine+
'ACTIVE=Activo'+NewLine+
'DELETE=Borrar'+NewLine+
'ALIGNMENT=Alineación'+NewLine+
'ADJUST FRAME=Ajustar Marco'+NewLine+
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
'DRAW LINE=Dibujar Línea'+NewLine+
'FUNCTIONS=Funciones'+NewLine+
'SOURCE SERIES=Series Origen'+NewLine+
'ABOVE=Arriba'+NewLine+
'BELOW=Abajo'+NewLine+
'Dif. Limit=Límite Dif.'+NewLine+
'WITHIN=Dentro'+NewLine+
'EXTENDED=Extendidas'+NewLine+
'STANDARD=Estandard'+NewLine+
'STATS=Estadística'+NewLine+
'FINANCIAL=Financieras'+NewLine+
'OTHER=Otras'+NewLine+
'TEECHART GALLERY=Galería de Gráficos TeeChart'+NewLine+
'CONNECTING LINES=Líneas de Conexión'+NewLine+
'REDUCTION=Reducción'+NewLine+
'LIGHT=Luz'+NewLine+
'INTENSITY=Intensidad'+NewLine+
'FONT OUTLINES=Borde Fuentes'+NewLine+
'SMOOTH SHADING=Sombras suaves'+NewLine+
'AMBIENT LIGHT=Luz Ambiente'+NewLine+
'MOUSE ACTION=Acción del Ratón'+NewLine+
'CLOCKWISE=Segun horario'+NewLine+
'ANGLE INCREMENT=Incremento Angulo'+NewLine+
'RADIUS INCREMENT=Incremento Radio'+NewLine+
'PRINTER=Impresora'+NewLine+
'SETUP=Opciones'+NewLine+
'ORIENTATION=Orientación'+NewLine+
'PORTRAIT=Vertical'+NewLine+
'LANDSCAPE=Horizontal'+NewLine+
'MARGINS (%)=Márgenes (%)'+NewLine+
'MARGINS=Márgenes'+NewLine+
'DETAIL=Detalle'+NewLine+
'MORE=Más'+NewLine+
'PROPORTIONAL=Proporcional'+NewLine+
'VIEW MARGINS=Ver Márgenes'+NewLine+
'RESET MARGINS=Márg. Defecto'+NewLine+
'PRINT=Imprimir'+NewLine+
'TEEPREVIEW EDITOR=Editor Impresión Preliminar'+NewLine+
'ALLOW MOVE=Permitir Mover'+NewLine+
'ALLOW RESIZE=Permitir Redimensionar'+NewLine+
'SHOW IMAGE=Ver Imagen'+NewLine+
'DRAG IMAGE=Arrastrar Imagen'+NewLine+
'AS BITMAP=Como mapa de bits'+NewLine+
'SIZE %=Tamaño %'+NewLine+
'FIELDS=Campos'+NewLine+
'SOURCE=Origen'+NewLine+
'SEPARATOR=Separador'+NewLine+
'NUMBER OF HEADER LINES=Líneas de cabecera'+NewLine+
'COMMA=Coma'+NewLine+
'EDITING=Editando'+NewLine+
'TAB=Tabulación'+NewLine+
'SPACE=Espacio'+NewLine+
'ROUND RECTANGLE=Rectáng. Redondeado'+NewLine+
'BOTTOM=Abajo'+NewLine+
'RIGHT=Derecha'+NewLine+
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
'LEFT RIGHT=Izquierda Derecha'+NewLine+
'RIGHT LEFT=Derecha Izquierda'+NewLine+
'FROM CENTER=Desde el centro'+NewLine+
'FROM TOP LEFT=Desde Izq. Arriba'+NewLine+
'FROM BOTTOM LEFT=Desde Izq. Abajo'+NewLine+
'SHOW WEEKDAYS=Ver Laborables'+NewLine+
'SHOW MONTHS=Ver Meses'+NewLine+
'SHOW PREVIOUS BUTTON=Ver Botón Anterior'+NewLine+
'SHOW NEXT BUTTON=Ver Botón Siguiente'+NewLine+
'TRAILING DAYS=Ver otros Días'+NewLine+
'SHOW TODAY=Ver Hoy'+NewLine+
'TRAILING=Otros Días'+NewLine+
'LOWERED=Hundido'+NewLine+
'RAISED=Elevado'+NewLine+
'HORIZ. OFFSET=Desplaz. Horiz.'+NewLine+
'VERT. OFFSET=Desplaz. Vert.'+NewLine+
'INNER=Dentro'+NewLine+
'LEN=Long.'+NewLine+
'AT LABELS ONLY=Sólo en etiquetas'+NewLine+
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
'X AND PERCENT=X y Porcentaje'+NewLine+
'X AND VALUE=X y Valor'+NewLine+
'RIGHT PERCENT=Porcentaje derecha'+NewLine+
'LEFT PERCENT=Porcentaje izquierda'+NewLine+
'LEFT VALUE=Valor izquierda'+NewLine+
'RIGHT VALUE=Valor derecha'+NewLine+
'PLAIN=Texto'+NewLine+
'LAST VALUES=Ultimos Valores'+NewLine+
'SERIES VALUES=Valores de Series'+NewLine+
'SERIES NAMES=Nombres de Series'+NewLine+
'NEW=Nuevo'+NewLine+
'EDIT=Editar'+NewLine+
'PANEL COLOR=Color de fondo'+NewLine+
'TOP BOTTOM=Arriba Abajo'+NewLine+
'BOTTOM TOP=Abajo Arriba'+NewLine+
'DEFAULT ALIGNMENT=Alineación defecto'+NewLine+
'EXPONENTIAL=Exponencial'+NewLine+
'LABELS FORMAT=Formato Etiquetas'+NewLine+
'MIN. SEPARATION %=Min. Separación %'+NewLine+
'YEAR=Año'+NewLine+
'MONTH=Mes'+NewLine+
'WEEK=Semana'+NewLine+
'WEEKDAY=Dia Laborable'+NewLine+
'MARK=Marcas'+NewLine+
'ROUND FIRST=Redondear primera'+NewLine+
'LABEL ON AXIS=Etiqueta en eje'+NewLine+
'COUNT=Número'+NewLine+
'POSITION %=Posición %'+NewLine+
'START %=Empieza %'+NewLine+
'END %=Termina %'+NewLine+
'OTHER SIDE=Lado opuesto'+NewLine+
'INTER-CHAR SPACING=Espacio entre caracteres'+NewLine+
'VERT. SPACING=Espaciado Vertical'+NewLine+
'POSITION OFFSET %=Desplazamiento %'+NewLine+
'GENERAL=General'+NewLine+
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
'VERTICAL SMALL=Vertical Pequeño'+NewLine+
'HORIZ. SMALL=Horizontal Pequeño'+NewLine+
'DIAG. SMALL=Diagonal Pequeño'+NewLine+
'BACK DIAG. SMALL=Diagonal Invert. Peq.'+NewLine+
'DIAG. CROSS SMALL=Cruz Diagonal Peq.'+NewLine+
'MINIMUM PIXELS=Mínimos pixels'+NewLine+
'ALLOW SCROLL=Permitir Desplaz.'+NewLine+
'SWAP=Cambiar'+NewLine+
'GRADIENT EDITOR=Editor de Gradiente'+NewLine+
'TEXT STYLE=Estilo de textos'+NewLine+
'DIVIDING LINES=Líneas de División'+NewLine+
'SYMBOLS=Símbolos'+NewLine+
'CHECK BOXES=Casillas'+NewLine+
'FONT SERIES COLOR=Color de Series'+NewLine+
'LEGEND STYLE=Estilo de Leyenda'+NewLine+
'POINTS PER PAGE=Puntos por página'+NewLine+
'SCALE LAST PAGE=Escalar última página'+NewLine+
'CURRENT PAGE LEGEND=Leyenda con página actual'+NewLine+
'BACKGROUND=Fondo'+NewLine+
'BACK IMAGE=Imagen fondo'+NewLine+
'STRETCH=Ajustar'+NewLine+
'TILE=Mosaico'+NewLine+
'BORDERS=Bordes'+NewLine+
'CALCULATE EVERY=Calcular cada'+NewLine+
'NUMBER OF POINTS=Número puntos'+NewLine+
'RANGE OF VALUES=Rango de valores'+NewLine+
'FIRST=Primero'+NewLine+
'LAST=Ultimo'+NewLine+
'ALL POINTS=Todos los puntos'+NewLine+
'DATA SOURCE=Origen de Datos'+NewLine+
'WALLS=Pared'+NewLine+
'PAGING=Página'+NewLine+
'CLONE=Duplicar'+NewLine+
'TITLES=Título'+NewLine+
'TOOLS=Herramientas'+NewLine+
'EXPORT=Exportar'+NewLine+
'CHART=Gráfico'+NewLine+
'BACK=Fondo'+NewLine+
'LEFT AND RIGHT=Izq. y Derecha'+NewLine+
'SELECT A CHART STYLE=Seleccione tipo de Gráfico'+NewLine+
'SELECT A DATABASE TABLE=Seleccione una Tabla'+NewLine+
'TABLE=Tabla'+NewLine+
'SELECT THE DESIRED FIELDS TO CHART=Seleccione los campos a graficar'+NewLine+
'SELECT A TEXT LABELS FIELD=Campo de etiquetas'+NewLine+
'CHOOSE THE DESIRED CHART TYPE=Seleccione el tipo deseado'+NewLine+
'CHART PREVIEW=Visión Preliminar'+NewLine+
'SHOW LEGEND=Ver Leyenda'+NewLine+
'SHOW MARKS=Ver Marcas'+NewLine+
'FINISH=Terminar'+NewLine+
'RANDOM=Aleatorio'+NewLine+
'DRAW EVERY=Dibujar cada'+NewLine+
'ARROWS=Flechas'+NewLine+
'ASCENDING=Ascendente'+NewLine+
'DESCENDING=Descendente'+NewLine+
'VERTICAL AXIS=Eje Vertical'+NewLine+
'DATETIME=Fecha/Hora'+NewLine+
'TOP AND BOTTOM=Superior e Inferior'+NewLine+
'HORIZONTAL AXIS=Eje Horizontal'+NewLine+
'PERCENTS=Porcentajes'+NewLine+
'VALUES=Valores'+NewLine+
'FORMATS=Formatos'+NewLine+
'SHOW IN LEGEND=Ver en Leyenda'+NewLine+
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
'ALL SERIES VISIBLE=Todas las Series Visible'+NewLine+
'MARGIN=Margen'+NewLine+
'DIAGONAL=Diagonal'+NewLine+
'LEFT TOP=Izquierda Arriba'+NewLine+
'LEFT BOTTOM=Izquierda Abajo'+NewLine+
'RIGHT TOP=Derecha Arriba'+NewLine+
'RIGHT BOTTOM=Derecha Abajo'+NewLine+
'EXACT DATE TIME=Fecha/Hora Exacta'+NewLine+
'RECT. GRADIENT=Gradiente'+NewLine+
'CROSS SMALL=Cruz pequeña'+NewLine+
'AVG=Media'+NewLine+
'FUNCTION=Función'+NewLine+
'AUTO=Auto'+NewLine+
'ONE MILLISECOND=Un milisegundo'+NewLine+
'ONE SECOND=Un segundo'+NewLine+
'FIVE SECONDS=Cinco segundos'+NewLine+
'TEN SECONDS=Diez segundos'+NewLine+
'FIFTEEN SECONDS=Quince segundos'+NewLine+
'THIRTY SECONDS=Trenta segundos'+NewLine+
'ONE MINUTE=Un minuto'+NewLine+
'FIVE MINUTES=Cinco minutos'+NewLine+
'TEN MINUTES=Diez minutos'+NewLine+
'FIFTEEN MINUTES=Quince minutos'+NewLine+
'THIRTY MINUTES=Trenta minutos'+NewLine+
'TWO HOURS=Dos horas'+NewLine+
'SIX HOURS=Seis horas'+NewLine+
'TWELVE HOURS=Doce horas'+NewLine+
'ONE DAY=Un dia'+NewLine+
'TWO DAYS=Dos dias'+NewLine+
'THREE DAYS=Tres dias'+NewLine+
'ONE WEEK=Una semana'+NewLine+
'HALF MONTH=Medio mes'+NewLine+
'ONE MONTH=Un mes'+NewLine+
'TWO MONTHS=Dos meses'+NewLine+
'THREE MONTHS=Tres meses'+NewLine+
'FOUR MONTHS=Cuatro meses'+NewLine+
'SIX MONTHS=Seis meses'+NewLine+
'IRREGULAR=Irregular'+NewLine+
'CLICKABLE=Clicable'+NewLine+
'ROUND=Redondo'+NewLine+
'FLAT=Plano'+NewLine+
'PIE=Pastel'+NewLine+
'HORIZ. BAR=Barra Horiz.'+NewLine+
'BUBBLE=Burbuja'+NewLine+
'SHAPE=Forma'+NewLine+
'POINT=Puntos'+NewLine+
'FAST LINE=Línea Rápida'+NewLine+
'CANDLE=Vela'+NewLine+
'VOLUME=Volumen'+NewLine+
'HORIZ LINE=Línea Horiz.'+NewLine+
'SURFACE=Superfície'+NewLine+
'LEFT AXIS=Eje Izquierdo'+NewLine+
'RIGHT AXIS=Eje Derecho'+NewLine+
'TOP AXIS=Eje Superior'+NewLine+
'BOTTOM AXIS=Eje Inferior'+NewLine+
'CHANGE SERIES TITLE=Cambiar Título de Series'+NewLine+
'DELETE %S ?=Eliminar %s ?'+NewLine+
'DESIRED %S INCREMENT=Incremento %s deseado'+NewLine+
'INCORRECT VALUE. REASON: %S=Valor incorrecto. Razón: %s'+NewLine+
'FillSampleValues NumValues must be > 0=FillSampleValues. Número de valores debe ser > 0.'+NewLine+
'VISIT OUR WEB SITE !=Visite nuestra Web !'+NewLine+
'SHOW PAGE NUMBER=Ver Número de Página'+NewLine+
'PAGE NUMBER=Número de Página'+NewLine+
'PAGE %D OF %D=Pág. %d de %d'+NewLine+
'TEECHART LANGUAGES=Lenguajes de TeeChart'+NewLine+
'CHOOSE A LANGUAGE=Escoja un idioma'+NewLine+
'SELECT ALL=Seleccionar Todas'+NewLine+
'MOVE UP=Mover Arriba'+NewLine+
'MOVE DOWN=Mover Abajo'+NewLine+
'DRAW ALL=Dibujar todo'+NewLine+
'TEXT FILE=Archivo de Texto'+NewLine+
'IMAG. SYMBOL=Símbolo Imag.'+NewLine+
'DRAG REPAINT=Repinta todo'+NewLine+
'NO LIMIT DRAG=Sin límites arrastre'+NewLine+
'AVAILABLE LANGUAGES=Lenguajes disponibles'+NewLine+
'PERIOD=Periodo'+NewLine+
'FILL 80%=Relleno 80%'+NewLine+
'FILL 60%=Relleno 60%'+NewLine+
'FILL 40%=Relleno 40%'+NewLine+
'FILL 20%=Relleno 20%'+NewLine+
'FILL 10%=Relleno 10%'+NewLine+
'ZIG ZAG=Zig-Zag'+NewLine+
'IGNORE NULLS=Ignorar nulos'+NewLine+
'LIGHT 0=Luz 0'+NewLine+
'LIGHT 1=Luz 1'+NewLine+
'LIGHT 2=Luz 2'+NewLine+
'DRAW STYLE=Estilo'+NewLine+
'POINTS=Puntos'+NewLine+
'EXPORT DIALOG=Diálogo de Exportación'+NewLine+
'POINT COLORS=Color de puntos'+NewLine+
'OUTLINE GRADIENT=Gradiente en borde'+NewLine+
'GAUGES=Indicadores'+NewLine+
'RADIAL=Radial'+NewLine+
'RADIAL OFFSET=Desplaz. Radial'+NewLine+
'SHADOW EDITOR=Editor de Sombra'+NewLine+
'3D GRID TRANSPOSE=Invertir matriz 3D'+NewLine+
'EXTRA LEGEND=Leyenda Extra'+NewLine+
'GANTT DRAG=Arrastra Gantt'+NewLine+
'GRID BAND TOOL=Bandas en rejilla'+NewLine+
'SERIES ANIMATION=Animación de Series'+NewLine+
'UP=Arriba'+NewLine+
'DOWN=Abajo'+NewLine+
'CALLOUT=Enlace'+NewLine+
'TEXT ALIGNMENT=Alineación texto'+NewLine+
'DISTANCE=Distancia'+NewLine+
'ARROW HEAD=Cabeza flecha'+NewLine+
'POINTER=Puntero'+NewLine+
'CALCULATE USING=Calcular usando'+NewLine+
'EVERY NUMBER OF POINTS=Cada num. puntos'+NewLine+
'EVERY RANGE=Cada rango'+NewLine+
'INCLUDE NULL VALUES=Incluir nulos'+NewLine+
'DATE=Fecha'+NewLine+
'ENTER DATE=Entrar fecha'+NewLine+
'ENTER TIME=Entrar hora'+NewLine+
'CYLINDER=Cilindro'+NewLine+
'DEVIATION=Desviación'+NewLine+
'UPPER=Superior'+NewLine+
'LOWER=Inferior'+NewLine+
'CONSTANT=Constante'+NewLine+
'SHOW LABELS=Ver textos'+NewLine+
'SHOW COLORS=Ver colores'+NewLine+
'XYZ SERIES=Series xyz'+NewLine+
'SHOW X VALUES=Ver valores X'+NewLine+
'ACCUMULATE=Acumular'+NewLine+
'SMOOTH=Suave'+NewLine+
'INTERPOLATE=Interpolar'+NewLine+
'START X=Inicio X'+NewLine+
'STEP=Paso'+NewLine+
'NUM. POINTS=Num. puntos'+NewLine+
'COLOR EACH LINE=Color cada linea'+NewLine+
'SORT BY=Ordenar por'+NewLine+
'CALCULATION=Cálculo'+NewLine+
'GROUP=Grupo'+NewLine+
'WEIGHT=Ponderar'+NewLine+
'EDIT LEGEND=Editar Leyenda'+NewLine+
'OFFSET=Desplaz.'+NewLine+
'DEFAULT BORDER=Borde defecto'+NewLine+
'SEPARATION=Separación'+NewLine+
'ROUND BORDER=Borde redondo'+NewLine+
'NUMBER OF SAMPLE VALUES=Num. muestras'+NewLine+
'DIF. LIMIT=Limite dif.'+NewLine+
'RESIZE PIXELS TOLERANCE=Tolerancia pixels'+NewLine+
'FULL REPAINT=Repintar todo'+NewLine+
'END POINT=Punto final'+NewLine+
'BAND 1=Banda 1'+NewLine+
'BAND 2=Banda 2'+NewLine+
'TRANSPOSE NOW=Invertir'+NewLine+
'NOTHING=Nada'+NewLine+
'LEFT TRIANGLE=Triángulo Izq.'+NewLine+
'RIGHT TRIANGLE=Triángulo Der.'+NewLine+
'PERIOD 1=Periodo 1'+NewLine+
'PERIOD 2=Periodo 2'+NewLine+
'PERIOD 3=Periodo 3'+NewLine+
'HISTOGRAM=Histograma'+NewLine+
'EXP. LINE=Linea Exp.'+NewLine+
'WEIGHTED=Ponderado'+NewLine+
'WEIGHTED BY INDEX=Ponderar indices'+NewLine+
'BOX SIZE=Tamaño caja'+NewLine+
'REVERSAL AMOUNT=Valor inversión'+NewLine+
'PERCENTAGE=Porcentaje'+NewLine+
'COMPLETE R.M.S.=RMS completa'+NewLine+
'BUTTON=Botón'+NewLine+
'ALL=Todo'+NewLine+
'START AT MIN. VALUE=Empezar en valor mín.'+NewLine+
'EXECUTE !=Ejecutar !'+NewLine+
'WEB URL=Dirección web'+NewLine+
'SELF STACK=Apilado sí mismo'+NewLine+
'SIDE LINES=Lineas laterales'+NewLine+
'COVER=Cubierta'+NewLine+
'VALUE SOURCE=Fuente valores'+NewLine+

'BEVEL SIZE=Tam. Marco'+NewLine+
'DELETE ROW=Eliminar fila'+NewLine+
'VOLUME SERIES=Serie Volumen'+NewLine+
'SINGLE=Unico'+NewLine+
'REMOVE CUSTOM COLORS=Eliminar colores'+NewLine+
'USE PALETTE MINIMUM=Usar mínimo paleta'+NewLine+
'AXIS MAXIMUM=Máximo eje'+NewLine+
'AXIS CENTER=Centro eje'+NewLine+
'AXIS MINIMUM=Mínimo eje'+NewLine+
'DAILY (NONE)=Diario'+NewLine+
'WEEKLY=Semanal'+NewLine+
'MONTHLY=Mensual'+NewLine+
'BI-MONTHLY=Bimensual'+NewLine+
'QUARTERLY=Trimestral'+NewLine+
'YEARLY=Anual'+NewLine+
'DATETIME PERIOD=Periodo fecha/hora'+NewLine+
'CASE SENSITIVE=Mayusc./Minusc.'+NewLine+
'DRAG STYLE=Estilo arrastre'+NewLine+
'SQUARED=Cuadrado'+NewLine+
'GRID 3D SERIES=Serie 3D'+NewLine+
'DARK BORDER=Borde oscuro'+NewLine+
'PIE SERIES=Serie Pastel'+NewLine+
'FOCUS=Marcar'+NewLine+
'EXPLODE=Expandir'+NewLine+
'FACTOR=Factor'+NewLine+
'CHART FROM TEMPLATE (*.TEE FILE)=Desde archivo plantilla (*.tee)'+NewLine+
'OPEN TEECHART TEMPLATE FILE FROM=Abrir plantilla desde'+NewLine+
'BINARY=Binario'+NewLine+
'VOLUME OSCILLATOR=Oscilador Volumen'+NewLine+
'PIE SLICES=Porciones pastel'+NewLine+
'ARROW WIDTH=Ancho flecha'+NewLine+
'ARROW HEIGHT=Alto flecha'+NewLine+
'DEFAULT COLOR=Color defecto'+NewLine+
'BALANCE=Balance'
;
  end;
end;

Procedure TeeSetMexican;
begin
  TeeCreateMexican;
  TeeLanguage:=TeeMexicanLanguage;
  TeeMexicanConstants;
  TeeLanguageHotKeyAtEnd:=False;
  TeeLanguageCanUpper:=True;
end;

initialization
finalization
  FreeAndNil(TeeMexicanLanguage);
end.
