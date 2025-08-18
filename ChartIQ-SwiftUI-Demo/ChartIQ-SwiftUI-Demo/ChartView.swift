import SwiftUI
import ChartIQ

struct ChartView: View {
    @State private var selectedSymbol: String? = nil
    @State private var selectedInterval: String? = nil
    @State private var isCrosshairsEnabled: Bool = false
    @State private var isDrawToolEnabled: Bool = false
    
    @Binding var chartIQViewInstance: ChartIQView? // New binding to receive the ChartIQView instance

    var body: some View {
        VStack {
            ChartIQViewRepresentable(
                selectedSymbol: $selectedSymbol,
                selectedInterval: $selectedInterval,
                isCrosshairsEnabled: $isCrosshairsEnabled,
                isDrawToolEnabled: $isDrawToolEnabled,
                chartIQViewInstance: $chartIQViewInstance // Pass the binding down
            )
        }
        .navigationTitle("Chart")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct ChartView_Previews: PreviewProvider {
    @State static var previewChartIQView: ChartIQView? = nil

    static var previews: some View {
        ChartView(chartIQViewInstance: $previewChartIQView)
    }
}

