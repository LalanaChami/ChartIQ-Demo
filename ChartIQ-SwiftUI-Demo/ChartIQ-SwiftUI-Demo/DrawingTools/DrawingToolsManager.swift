//
//  DrawingToolsManager.swift
//  ChartIQ-SwiftUI-Demo
//
//  Created by Lalana Thanthirigama on 2025-08-18.
//

import Foundation
import ChartIQ
import Combine

class DrawingToolsManager: ObservableObject {
    private var chartIQView: ChartIQView

    init(chartIQView: ChartIQView) {
        self.chartIQView = chartIQView
    }

    func updateChartIQView(_ newChartIQView: ChartIQView) {
        self.chartIQView = newChartIQView
    }

    func getDrawingParameters(for tool: ChartIQDrawingTool) -> [String: Any]? {
        return chartIQView.getDrawingParameters(tool)
    }

    func setDrawingParameters(for tool: ChartIQDrawingTool, parameters: [String: Any]) {
        for (key, value) in parameters {
            chartIQView.setDrawingParameter(key, value: value)
        }
    }

    func getCurrentDrawTool() -> ChartIQDrawingTool? {
        return chartIQView.getCurrentDrawTool()
    }

    func undoDrawing() {
        chartIQView.undoDrawing()
    }

    func redoDrawing() {
        chartIQView.redoDrawing()
    }

    func clearDrawing() {
        chartIQView.clearDrawing()
    }

    func deleteDrawing() {
        chartIQView.deleteDrawing()
    }

    func setDrawingTool(_ tool: ChartIQDrawingTool) {
        // TODO: Integrate with ChartIQView's drawing tool selection API.
        chartIQView.enableDrawing(tool) // No such method!

    }
}
