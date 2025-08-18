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
