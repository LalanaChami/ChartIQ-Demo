//
//  Extensions.swift
//  ChartIQ-SwiftUI-Demo
//
//  Created by Lalana Thanthirigama on 2025-08-17.
//

import SwiftUI
import ChartIQ

extension UIImage {

  struct ChartIQChartType {
    internal static let candleImage = UIImage(named: "chartStyleCandlesIcon")
    internal static let barImage = UIImage(named: "chartStyleBarIcon")
    internal static let coloredBarImage = UIImage(named: "chartStyleColoredBarIcon")
    internal static let lineImage = UIImage(named: "chartStyleLineIcon")
    internal static let vertexLineImage = UIImage(named: "chartStyleVertexLineIcon")
    internal static let stepImage = UIImage(named: "chartStyleStepIcon")
    internal static let mountainImage = UIImage(named: "chartStyleMountainIcon")
    internal static let baselineImage = UIImage(named: "chartStyleBaselineIcon")
    internal static let hollowCandleImage = UIImage(named: "chartStyleHollowCandleIcon")
    internal static let volumeCandleImage = UIImage(named: "chartStyleVolumeCandleIcon")
    internal static let coloredHLCBarImage = UIImage(named: "chartStyleColoredHLCBarIcon")
    internal static let scatterplotImage = UIImage(named: "chartStyleScatterplotIcon")
    internal static let histogramImage = UIImage(named: "chartStyleHistogramIcon")
  }
}

// MARK: - ChartIQChartType Image Extensions

extension ChartIQChartType {

  // MARK: - Internal Properties

  internal var typeImage: UIImage? {
    switch self {
    case .candle:
      return UIImage.ChartIQChartType.candleImage
    case .bar:
      return UIImage.ChartIQChartType.barImage
    case .coloredBar:
      return UIImage.ChartIQChartType.coloredBarImage
    case .line:
      return UIImage.ChartIQChartType.lineImage
    case .vertexLine:
      return UIImage.ChartIQChartType.vertexLineImage
    case .step:
      return UIImage.ChartIQChartType.stepImage
    case .mountain:
      return UIImage.ChartIQChartType.mountainImage
    case .baseline:
      return UIImage.ChartIQChartType.baselineImage
    case .hollowCandle:
      return UIImage.ChartIQChartType.hollowCandleImage
    case .volumeCandle:
      return UIImage.ChartIQChartType.volumeCandleImage
    case .coloredHLCBar:
      return UIImage.ChartIQChartType.coloredHLCBarImage
    case .scatterplot:
      return UIImage.ChartIQChartType.scatterplotImage
    case .histogram:
      return UIImage.ChartIQChartType.histogramImage
    }
  }
}

extension UIImage {

  struct ChartIQDrawingTool {
    internal static let noToolImage = UIImage(named: "drawingToolNoToolIcon")
    internal static let measureImage = UIImage(named: "drawingToolMeasureIcon")
    internal static let annotationImage = UIImage(named: "drawingToolAnnotationIcon")
    internal static let arrowImage = UIImage(named: "drawingToolArrowIcon")
    internal static let averageImage = UIImage(named: "drawingToolAverageLineIcon")
    internal static let calloutImage = UIImage(named: "drawingToolCalloutIcon")
    internal static let channelImage = UIImage(named: "drawingToolChannelIcon")
    internal static let checkImage = UIImage(named: "drawingToolCheckIcon")
    internal static let continuousImage = UIImage(named: "drawingToolContinuousLineIcon")
    internal static let crossImage = UIImage(named: "drawingToolCrossIcon")
    internal static let crosslineImage = UIImage(named: "drawingToolCrosslineIcon")
    internal static let doodleImage = UIImage(named: "drawingToolDoodleIcon")
    internal static let elliottWaveImage = UIImage(named: "drawingToolElliottWaveIcon")
    internal static let ellipseImage = UIImage(named: "drawingToolElipseIcon")
    internal static let fibArcImage = UIImage(named: "drawingToolFibArcIcon")
    internal static let fibFanImage = UIImage(named: "drawingToolFibFanIcon")
    internal static let fibProjectionImage = UIImage(named: "drawingToolFibProjectionIcon")
    internal static let fibRetracementImage = UIImage(named: "drawingToolFibRetracementIcon")
    internal static let fibTimeZoneImage = UIImage(named: "drawingToolFibTimeZoneIcon")
    internal static let focusImage = UIImage(named: "drawingToolFocusIcon")
    internal static let gannFanImage = UIImage(named: "drawingToolGannFanIcon")
    internal static let gartleyImage = UIImage(named: "drawingToolGartleyIcon")
    internal static let heartImage = UIImage(named: "drawingToolHeartIcon")
    internal static let horizontalImage = UIImage(named: "drawingToolHorizontalLineIcon")
    internal static let lineImage = UIImage(named: "drawingToolLineIcon")
    internal static let measurementLineImage = UIImage(named: "drawingToolMeasurementLineIcon")
    internal static let pitchforkImage = UIImage(named: "drawingToolPitchforkIcon")
    internal static let quadrantLinesImage = UIImage(named: "drawingToolQuadrantLinesIcon")
    internal static let rayImage = UIImage(named: "drawingToolRayIcon")
    internal static let rectangleImage = UIImage(named: "drawingToolRectangleIcon")
    internal static let regressionImage = UIImage(named: "drawingToolRegressionLineIcon")
    internal static let speedResistanceArcImage = UIImage(named: "drawingToolSpeedResistanceArcIcon")
    internal static let speedResistanceLineImage = UIImage(named: "drawingToolSpeedResistanceLineIcon")
    internal static let starImage = UIImage(named: "drawingToolStarIcon")
    internal static let timeCycleImage = UIImage(named: "drawingToolTimeCycleIcon")
    internal static let tironeLevelsImage = UIImage(named: "drawingToolTironeLevelsIcon")
    internal static let trendImage = UIImage(named: "drawingToolTrendLineIcon")
    internal static let verticalImage = UIImage(named: "drawingToolVerticallineIcon")
    internal static let volumeProfileImage = UIImage(named: "drawingToolVolumeProfileIcon")
  }
}


extension ChartIQDrawingTool {

  internal var toolImage: UIImage? {
    switch self {
//    case .noTool:
//      return UIImage.ChartIQDrawingTool.noToolImage
    case .measure:
      return UIImage.ChartIQDrawingTool.measureImage
    case .annotation:
      return UIImage.ChartIQDrawingTool.annotationImage
    case .arrow:
      return UIImage.ChartIQDrawingTool.arrowImage
    case .average:
      return UIImage.ChartIQDrawingTool.averageImage
    case .callout:
      return UIImage.ChartIQDrawingTool.calloutImage
    case .channel:
      return UIImage.ChartIQDrawingTool.channelImage
    case .check:
      return UIImage.ChartIQDrawingTool.checkImage
    case .continuous:
      return UIImage.ChartIQDrawingTool.continuousImage
    case .cross:
      return UIImage.ChartIQDrawingTool.crossImage
    case .crossline:
      return UIImage.ChartIQDrawingTool.crosslineImage
    case .doodle:
      return UIImage.ChartIQDrawingTool.doodleImage
    case .elliottWave:
      return UIImage.ChartIQDrawingTool.elliottWaveImage
    case .ellipse:
      return UIImage.ChartIQDrawingTool.ellipseImage
    case .fibArc:
      return UIImage.ChartIQDrawingTool.fibArcImage
    case .fibFan:
      return UIImage.ChartIQDrawingTool.fibFanImage
    case .fibProjection:
      return UIImage.ChartIQDrawingTool.fibProjectionImage
    case .fibRetracement:
      return UIImage.ChartIQDrawingTool.fibRetracementImage
    case .fibTimeZone:
      return UIImage.ChartIQDrawingTool.fibTimeZoneImage
    case .focus:
      return UIImage.ChartIQDrawingTool.focusImage
    case .gannFan:
      return UIImage.ChartIQDrawingTool.gannFanImage
    case .gartley:
      return UIImage.ChartIQDrawingTool.gartleyImage
    case .heart:
      return UIImage.ChartIQDrawingTool.heartImage
    case .horizontal:
      return UIImage.ChartIQDrawingTool.horizontalImage
    case .line:
      return UIImage.ChartIQDrawingTool.lineImage
    case .measurementLine:
      return UIImage.ChartIQDrawingTool.measurementLineImage
    case .pitchfork:
      return UIImage.ChartIQDrawingTool.pitchforkImage
    case .quadrantLines:
      return UIImage.ChartIQDrawingTool.quadrantLinesImage
    case .ray:
      return UIImage.ChartIQDrawingTool.rayImage
    case .rectangle:
      return UIImage.ChartIQDrawingTool.rectangleImage
    case .regression:
      return UIImage.ChartIQDrawingTool.regressionImage
    case .speedResistanceArc:
      return UIImage.ChartIQDrawingTool.speedResistanceArcImage
    case .speedResistanceLine:
      return UIImage.ChartIQDrawingTool.speedResistanceLineImage
    case .star:
      return UIImage.ChartIQDrawingTool.starImage
    case .timeCycle:
      return UIImage.ChartIQDrawingTool.timeCycleImage
    case .tironeLevels:
      return UIImage.ChartIQDrawingTool.tironeLevelsImage
    case .trendLine:
      return UIImage.ChartIQDrawingTool.trendImage
    case .vertical:
      return UIImage.ChartIQDrawingTool.verticalImage
    case .volumeProfile:
      return UIImage.ChartIQDrawingTool.volumeProfileImage
    }
  }
}
