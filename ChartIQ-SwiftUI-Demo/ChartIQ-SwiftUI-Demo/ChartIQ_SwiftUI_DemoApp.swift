//
//  ChartIQ_SwiftUI_DemoApp.swift
//  ChartIQ-SwiftUI-Demo
//
//  Created by Lalana Thanthirigama on 2025-08-13.
//

import SwiftUI
import ChartIQ

@main
struct ChartIQ_SwiftUI_DemoApp: App {
    init() {
        ChartIQView.start(url: Const.General.chartIQURL)
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
