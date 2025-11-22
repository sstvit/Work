{ This file was automatically created by Lazarus. Do not edit!
  This source is only used to compile and install the package.
 }

unit teechart;

interface

uses
  ArrowCha, Bar3D, BigCandl, BubbleCh, CandleCh, Chart, CurvFitt, DBChart, 
  DBEditCh, EditChar, ErrorBar, GanttCh, ImageBar, ImaPoint, MyPoint, 
  OHLChart, Series, StatChar, TeCanvas, TeeAbout, TeeActivityGauge,
  TeeActivityGaugeEdit, TeeADXFuncEditor, TeeAfrikaans, TeeAlligatorFuncEditor,
  TeeAnimate, TeeAnnToolEdit, TeeAntiAlias, TeeArabic, TeeAreaEdit, TeeArrowEdi,
  TeeArrowTool, TeeArrowToolEditor, TeeAvgFuncEditor, TeeAxisArrowEdit, 
  TeeAxisBreaks, TeeAxisBreaksEditor, TeeAxisIncr, TeeAxisScrollEdit,
  TeeAxisToolEdit, TeeAxMaxMin, TeeBackImage, TeeBannerTool, 
  TeeBannerToolEditor, TeeBarEdit, TeeBarJoinEditor, TeeBaseFuncEdit,
  TeeBezie, TeeBmpOptions, TeeBollingerEditor, TeeBoxPlot, TeeBoxPlotEditor, 
  TeeBrazil, TeeBrushDlg, TeeBubbleEdit, TeeBulgarian, TeeCalendar, 
  TeeCalendarEditor, TeeCandlEdi, TeeCatalan, TeeCCIFunction, TeeChartActions, 
  TeeChartBook, TeeChartGrid, TeeChinese, TeeChineseSimp, TeeCircledEdit, 
  TeeCircularGauge, TeeCircularGaugeEditor, TeeClockEditor, TeeClustering, 
  TeeClusteringTool, TeeClusteringToolEditor, TeeCLVFunction, 
  TeeColorBandEdit, TeeColorGridEditor, TeeColorLineEditor, TeeComma, 
  TeeCompressOHLC, TeeConst, TeeContourEdit, TeeCount, TeeCroatian, TeeCumu, 
  TeeCursorEdit, TeeCurveFittingEditor, TeeCustEdit, TeeCustomFuncEditor, 
  TeeCustomLegendTool, TeeCustomLegendToolEditor, TeeCustomShapeEditor, 
  TeeCzech, TeeDanish, TeeDashBoard, TeeDashBoardEdit, TeeData, 
  TeeDataTableEditor, TeeDataTableTool, TeeDBCrossTab, TeeDBCrossTabEditor, 
  TeeDBEdit, TeeDBSumEdit, TeeDesignOptions, TeeDonut, TeeDonutEdit, 
  TeeDownSampling, TeeDragMarksEdit, TeeDragPoint, TeeDragPointEditor, 
  TeeDraw3D, TeeDrawLineEditor, TeeDutch, TeeEdi3D, TeeEdiAxis, TeeEdiFont, 
  TeeEdiGene, TeeEdiGrad, TeeEdiLege, TeeEdiPage, TeeEdiPane, TeeEdiPeri, 
  TeeEdiSeri, TeeEdit, TeeEditAnimations, TeeEditCha, TeeEdiTitl, TeeEditPro, 
  TeeEditTools, TeeEdiWall, TeeEmfOptions, TeeEquiVolEdi, TeeEquiVolume, 
  TeeErrBarEd, TeeErrorPoint, TeeErrorPoint3DEdit, TeeErrorPointEdit, 
  TeeExcelSource, TeeExpandAnimationEdit, TeeExpAveFuncEdit, TeeExport, 
  TeeExtraLegendTool, TeeExtraLegendToolEditor, TeeFaderTool, TeeFarsi, 
  TeeFibonacci, TeeFibonacciEditor, TeeFilters, TeeFiltersEditor, TeeFinnish, 
  TeeFLineEdi, TeeFormatting, TeeFrames, TeeFrameTool, TeeFrameToolEditor, 
  TeeFrench, TeeFuncEdit, TeeFunci, TeeFunnel, TeeFunnelEditor, TeeGalician, 
  TeeGalleryAlternate, TeeGalleryPanel, TeeGally, TeeGanttEdi, TeeGanttTool, 
  TeeGanttToolEditor, TeeGaugeEditor, TeeGauges, TeeGeometry, TeeGerman, 
  TeeGridBandToolEdit, TeeGriEd, TeeHebrew, TeeHellenic, TeeHighLowEdit, 
  TeeHighLowLine, TeeHighLowLineEditor, TeeHindi, TeeHistoEdit, TeeHistogram, 
  TeeHtml, TeeHTML5Canvas, TeeHungarian, TeeImaEd, TeeImageToolEdit, 
  TeeIndonesian, TeeInspector, TeeIsoSurface, TeeItalian, TeeJapanese, 
  TeeJavaScript, TeeJavascriptEditor, TeeKagiSeries, TeeKagiSeriesEditor, 
  TeeKnobGauge, TeeKnobGaugeEditor, TeeKorean, TeeLatvian, TeeLegendPalette, 
  TeeLegendPaletteEditor, TeeLegendScrollBar, TeeLegendScrollBarEditor, 
  TeeLighting, TeeLinearGauge, TeeLinearGaugeEditor, TeeLinePointEditor, 
  TeeLinkTool, TeeLinkToolEditor, TeeLisB, TeeLithuanian, TeeMACDFuncEdit, 
  TeeMagnifyTool, TeeMalaysian, TeeMapSeries, TeeMapSeriesEdit, TeeMargins, 
  TeeMarksTipToolEdit, TeeMexican, TeeMoneyFlowFuncEdit, TeeMouseCursor, 
  TeeMovAveFuncEdit, TeeNavigator, TeeNearestToolEditor, TeEngine, 
  TeeNorwegian, TeeNumericGauge, TeeNumericGaugeEditor, TeeOBVFunction, 
  TeeOrgSeries, TeeOrgSeriesEditor, TeePageNumTool, TeePageNumToolEditor, 
  TeePenDlg, TeePieEdit, TeePieTool, TeePieToolEditor, TeePo3DEdit, TeePoEdi, 
  TeePoin3, TeePointFigure, TeePolar, TeePolarEditor, TeePolarGrid, 
  TeePolarGridEditor, TeePolish, TeePoly, TeePortuguese, TeePrevi, 
  TeePreviewPanel, TeePreviewPanelEditor, TeeProCo, TeeProcs, TeePSCanvas, 
  TeePVOFunction, TeePyramid, TeePyramidEdit, TeeRenkoSeries, 
  TeeRenkoSeriesEditor, TeeRMSFuncEdit, TeeRomanian, TeeRose, TeeRoseEditor, 
  TeeRotateToolEditor, TeeRussian, TeeRVIFuncEditor, TeeSAR, TeeScroB, 
  TeeScrollPagerEditor, TeeScrollPagerTool, TeeSelectList, TeeSelectorTool, 
  TeeSelectorToolEditor, TeeSerbian, TeeSeriesAnimEdit, TeeSeriesBandTool, 
  TeeSeriesBandToolEditor, TeeSeriesRegion, TeeSeriesRegionEditor, 
  TeeSeriesStats, TeeSeriesStatsEditor, TeeSeriesTextEd, TeeShadowEditor, 
  TeeShape, TeeShapeEdi, TeeSHP, TeeSlovak, TeeSlovene, TeeSmith, 
  TeeSmithEdit, TeeSmoothFuncEdit, TeeSourceEdit, TeeSpanish, TeeSpline, 
  TeeStackBarEdit, TeeStore, TeeStringsEditor, TeeSubChart, TeeSubChartEditor, 
  TeeSubsetEditor, TeeSurfa, TeeSurfaceTool, TeeSurfaceToolEditor, 
  TeeSurfEdit, TeeSwedish, TeeSymbolEditor, TeeTagCloud, TeeTagCloudEditor, 
  TeeTernary, TeeTernaryEdit, TeeText3D, TeeThemeEditor, TeeThemes, TeeTools, 
  TeeToolSeriesEdit, TeeToolsGallery, TeeToolsGalleryDemos, TeeTowerEdit, 
  TeeTranslate, TeeTransposeSeries, TeeTransposeSeriesEditor, 
  TeeTransposeTool, TeeTransposeToolEditor, TeeTreeMapSeries, 
  TeeTreeMapSeriesEditor, TeeTriangulate, TeeTriSurface, TeeTriSurfEdit, 
  TeeTurkish, TeeUkrainian, TeeUnicode, TeeUrdu, TeeURL, TeeVectorEdit, 
  TeeVisualsEditor, TeeVMLCanvas, TeeVolEd, TeeVolumePipe, 
  TeeVolumePipeEditor, TeeVRML3D, TeeWaterFallEdit, TeeWindRoseEditor, 
  TeeWorldSeries, TeeWorldSeriesEditor, TeeXAMLCanvas, TeeXAMLCanvasEditor, 
  TeeXML, TeExport, TeeChartReg, TeeChartPro, TeeAnimations, 
  TeeAnimationsGallery,TeeActivityGauge, TeeActivityGaugeEdit,
  TeeEqualizerEdit,TeeViolinEdit,TeeKDEEdit,

  {$IFDEF MSWINDOWS}
  TeeGDIPlus, OpenGL2,
  {$ENDIF}

  LazarusPackageIntf;

implementation

procedure Register;
begin
  RegisterUnit('TeeChartReg', @TeeChartReg.Register);
  RegisterUnit('TeeChartPro', @TeeChartPro.Register);
end;

initialization
  RegisterPackage('teechart', @Register);
end.
