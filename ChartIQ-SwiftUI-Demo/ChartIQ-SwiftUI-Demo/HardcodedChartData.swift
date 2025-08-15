//
//  HardcodedChartData.swift
//  ChartIQ-SwiftUI-Demo
//
//  Created by Lalana Thanthirigama on 2025-08-13.
//

import Foundation

struct HardcodedChartData {
    static func generateData() -> [[AnyHashable: Any]] {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"

        var data: [[AnyHashable: Any]] = []
        var currentDate = dateFormatter.date(from: "2023-01-01")!
        var lastClose: Double = 103.0

        for i in 0..<500 {
            let open = lastClose + Double.random(in: -2.0...2.0)
            let high = open + Double.random(in: 0.5...3.0)
            let low = open - Double.random(in: 0.5...3.0)
            let close = open + Double.random(in: -1.5...1.5)
            let volume = Double.random(in: 50000.0...200000.0)

            data.append([
                "Date": currentDate,
                "Open": open,
                "High": high,
                "Low": low,
                "Close": close,
                "Volume": volume
            ])

            lastClose = close
            currentDate = Calendar.current.date(byAdding: .day, value: 1, to: currentDate)! // Increment date by one day
        }

        return data
    }
}

