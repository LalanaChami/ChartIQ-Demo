import SwiftUI
import ChartIQ

struct ContentView: View {
    @State private var chartIQViewInstance: ChartIQView? = nil
    @StateObject private var studiesManager: StudiesManager = StudiesManager(chartIQView: ChartIQView()) // Temporary initialization

    var body: some View {
        TabView {
            ChartView(chartIQViewInstance: $chartIQViewInstance)
                .tabItem {
                    Label("Chart", systemImage: "chart.bar.fill")
                }

            StudiesView()
                .tabItem {
                    Label("Studies", systemImage: "book.closed.fill")
                }
                .environmentObject(studiesManager)
            
            ChartTypeSelectionView()
                .tabItem {
                    Label("Chart Types", systemImage: "chart.bar")
                }
                .environmentObject(studiesManager)
        }
        .onChange(of: chartIQViewInstance) { newChartIQView in
            // Update the StudiesManager when the ChartIQView instance becomes available
            if let chartIQView = newChartIQView {
                studiesManager.updateChartIQView(chartIQView)
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}

