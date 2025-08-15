import SwiftUI
import ChartIQ

struct ChartIQViewRepresentable: UIViewRepresentable {
    @Binding var selectedSymbol: String?
    @Binding var selectedInterval: String?
    @Binding var isCrosshairsEnabled: Bool
    @Binding var isDrawToolEnabled: Bool

    func makeUIView(context: Context) -> ChartIQView {
        let chartIQView = ChartIQView()
        chartIQView.dataSource = context.coordinator
        chartIQView.delegate = context.coordinator
        return chartIQView
    }

    func updateUIView(_ uiView: ChartIQView, context: Context) {
        // Update the ChartIQView if needed based on SwiftUI state changes
        // For example, if you want to programmatically enable/disable crosshairs:
        // uiView.enableCrosshairs(isCrosshairsEnabled)
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    class Coordinator: NSObject, ChartIQDelegate, ChartIQDataSource {
        var parent: ChartIQViewRepresentable

        init(_ parent: ChartIQViewRepresentable) {
            self.parent = parent
        }

        // MARK: - ChartIQDelegate (for ChartIQViewDelegate methods)

        func chartIQViewDidFinishLoading(_ chartIQView: ChartIQView) {
            print("ChartIQView finished loading")
            
            let rawData = HardcodedChartData.generateData()
            
            // Convert ChartIQData array to a format suitable for JSON serialization
            let serializableData = rawData.map { dict -> [String: Any] in
                var newDict: [String: Any] = [:]
                for (key, value) in dict {
                    if let stringKey = key as? String {
                        newDict[stringKey] = value
                    }
                }
                if let date = dict["Date"] as? Date {
                    let dateFormatter = ISO8601DateFormatter()
                    dateFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
                    newDict["Date"] = dateFormatter.string(from: date)
                }
                return newDict.compactMapValues { $0 }
            }

            do {
                let jsonData = try JSONSerialization.data(withJSONObject: serializableData, options: [])
                if let jsonString = String(data: jsonData, encoding: .utf8) {
                    print("Generated JSON String: \(jsonString)")
                    // Explicitly load chart data after the view is loaded, passing JSON string
                    chartIQView.loadChart("AAPL, \(jsonString)")
                } else {
                    print("Error converting data to JSON string")
                }
            } catch {
                print("Error serializing data to JSON: \(error)")
            }
        }

        func chartIQView(_ chartIQView: ChartIQView, didUpdateSymbol symbol: String) {
            parent.selectedSymbol = symbol
        }

        func chartIQView(_ chartIQView: ChartIQView, didUpdateInterval interval: String, periodicity: Int, timeUnit: ChartIQTimeUnit) {
            parent.selectedInterval = interval
        }

        func chartIQView(_ chartIQView: ChartIQView, didChangeCrosshairsStatus isEnabled: Bool) {
            parent.isCrosshairsEnabled = isEnabled
        }

        func chartIQView(_ chartIQView: ChartIQView, didChangeDrawingToolStatus isEnabled: Bool) {
            parent.isDrawToolEnabled = isEnabled
        }

        // MARK: - ChartIQDataSource (for ChartIQDataSource methods)

        func pullInitialData(by params: ChartIQQuoteFeedParams, completionHandler: @escaping ([ChartIQData]) -> Void) {
            print("pullInitialData triggered for symbol: \(params.symbol)")
            // This method is for when ChartIQ requests data from your app.
            // If you are loading data directly via loadChart(symbol:data:), this might not be called for initial load.
            // However, it's good to have it correctly implemented for other scenarios or if ChartIQ falls back to it.
            let rawData = HardcodedChartData.generateData()
            let chartIQDataArray = rawData.compactMap { dict -> ChartIQData? in
//                guard let date = dict["Date"] as? Date,
//                      let open = dict["Open"] as? Double,
//                      let high = dict["High"] as? Double,
//                      let low = dict["Low"] as? Double,
//                      let close = dict["Close"] as? Double,
//                      let volume = dict["Volume"] as? Double else { return nil }
                print("Processing dictionary: \(dict)")
                guard let date = dict["Date"] as? Date else {
                    print("Failed to cast Date: \(dict["Date"] ?? "nil")")
                    return nil
                }
                guard let open = dict["Open"] as? Double else {
                    print("Failed to cast Open: \(dict["Open"] ?? "nil")")
                    return nil
                }
                guard let high = dict["High"] as? Double else {
                    print("Failed to cast High: \(dict["High"] ?? "nil")")
                    return nil
                }
                guard let low = dict["Low"] as? Double else {
                    print("Failed to cast Low: \(dict["Low"] ?? "nil")")
                    return nil
                }
                guard let close = dict["Close"] as? Double else {
                    print("Failed to cast Close: \(dict["Close"] ?? "nil")")
                    return nil
                }
                guard let volume = dict["Volume"] as? Double else {
                    print("Failed to cast Volume: \(dict["Volume"] ?? "nil")")
                    return nil
                }
                print("Successfully parsed all values for date: \(date)")
//                return ChartIQData(date: date, open: open, high: high, low: low, close: close, volume: volume, adjClose: close)
                return ChartIQData(date: date, open: open, high: high, low: low, close: close, volume: volume, adjClose: close)
            }
            print("Number of ChartIQData objects created: \(chartIQDataArray.count)")
            completionHandler(chartIQDataArray)
        }

        func pullUpdateData(by params: ChartIQQuoteFeedParams, completionHandler: @escaping ([ChartIQData]) -> Void) {
            print("pullUpdateData triggered for symbol: \(params.symbol)")
            completionHandler([])
        }

        func pullPaginationData(by params: ChartIQQuoteFeedParams, completionHandler: @escaping ([ChartIQData]) -> Void) {
            print("pullPaginationData triggered for symbol: \(params.symbol)")
            completionHandler([])
        }
    }
}




