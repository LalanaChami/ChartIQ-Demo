//
//  ChartTypeSelectionView.swift
//  ChartIQ-SwiftUI-Demo
//
//  Created by Lalana Thanthirigama on 2025-08-17.
//

import SwiftUI
import ChartIQ

struct ChartTypeSelectionView: View {
    @EnvironmentObject var studiesManager: StudiesManager // Assuming StudiesManager can provide ChartIQView
    @Environment(\.dismiss) var dismiss

    // Define available chart types. You might want to get this dynamically from ChartIQView if possible.
    let chartTypes: [ChartIQChartType] = [
        .candle,
        .bar,
        .coloredBar,
        .line,
        .vertexLine,
        .step,
        .mountain,
        .baseline,
        .hollowCandle,
        .volumeCandle,
        .coloredHLCBar,
        .scatterplot,
        .histogram
    ]

    var body: some View {
        NavigationView {
            List {
                ForEach(chartTypes, id: \.self) {
                    chartType in
                    Button(action: {
                        // Assuming studiesManager has access to chartIQView
                        // and ChartIQView has a setChartType method.
                        studiesManager.chartIQView.setChartType(chartType)
                        dismiss()
                    }) {
                        HStack {
                            if let image = chartType.typeImage {
                                Image(uiImage: image)
                                    .resizable()
                                    .frame(width: 24, height: 24)
                            }
                            Text(chartType.stringValue.capitalized)
                        }
                    }
                }
            }
            .navigationTitle("Chart Types")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct ChartTypeSelectionView_Previews: PreviewProvider {
    static var previews: some View {
        ChartTypeSelectionView()
            .environmentObject(StudiesManager(chartIQView: ChartIQView()))
    }
}


