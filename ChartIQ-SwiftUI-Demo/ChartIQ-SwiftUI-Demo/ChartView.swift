import SwiftUI
import ChartIQ

struct ChartView: View {
    @State private var selectedSymbol: String? = nil
    @State private var selectedInterval: String? = nil
    @State private var isCrosshairsEnabled: Bool = false
    @State private var isDrawToolEnabled: Bool = false

    var body: some View {
        VStack {
            ChartIQViewRepresentable(
                selectedSymbol: $selectedSymbol,
                selectedInterval: $selectedInterval,
                isCrosshairsEnabled: $isCrosshairsEnabled,
                isDrawToolEnabled: $isDrawToolEnabled
            )
        }
        .navigationTitle("Chart")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct ChartView_Previews: PreviewProvider {
    static var previews: some View {
        ChartView()
    }
}


