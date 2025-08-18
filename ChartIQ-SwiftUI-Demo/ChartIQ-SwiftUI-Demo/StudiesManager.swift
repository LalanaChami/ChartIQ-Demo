//
//  StudiesManager.swift
//  ChartIQ-SwiftUI-Demo
//
//  Created by Lalana Thanthirigama on 2025-08-15.
//

import Foundation
import ChartIQ
import Combine

class StudiesManager: ObservableObject {
    @Published var activeStudies: [StudyViewModel] = []
    @Published var allAvailableStudies: [ChartIQStudy] = []

    private var chartIQView: ChartIQView

    init(chartIQView: ChartIQView) {
        self.chartIQView = chartIQView
    }

    func updateChartIQView(_ newChartIQView: ChartIQView) {
        self.chartIQView = newChartIQView
        // Optionally, reload studies if the view changes and studies might be different
        // reloadActiveStudies()
        // fetchAllAvailableStudies()
    }

    func fetchAllAvailableStudies() {
        // Assuming getAllStudies() returns [ChartIQStudy] directly or is asynchronous and needs a completion handler.
        // If it's synchronous, remove the closure.
        // If it's asynchronous with a different signature, adjust accordingly.
        // Based on the previous error, it's likely getAllStudies() is synchronous and returns [ChartIQStudy].
        self.allAvailableStudies = chartIQView.getAllStudies().sorted { $0.fullName < $1.fullName }
    }

    func reloadActiveStudies() {
        self.activeStudies = chartIQView.getActiveStudies().map { StudyViewModel(study: $0) }
    }

    func addStudy(_ study: ChartIQStudy, completion: @escaping (Bool) -> Void) {
        do {
            try chartIQView.addStudy(study, forClone: false)
            DispatchQueue.main.async {
                self.reloadActiveStudies()
                completion(true)
            }
        } catch {
            print("Error adding study: \(error)")
            DispatchQueue.main.async {
                completion(false)
            }
        }
    }

    func removeStudy(_ study: ChartIQStudy) {
        chartIQView.removeStudy(study)
        reloadActiveStudies()
    }

    func setStudy(_ study: ChartIQStudy, parameters: [String: Any]) {
        let stringParameters = parameters.mapValues { String(describing: $0) }
        _ = chartIQView.setStudyParameters(study, parameters: stringParameters)
        reloadActiveStudies()
    }

    func setStudy(_ study: ChartIQStudy, outputs: [String: Any]) {
        let stringOutputs = outputs.mapValues { String(describing: $0) }
        _ = chartIQView.setStudyParameters(study, parameters: stringOutputs) // Use setStudyParameters for outputs as well
        reloadActiveStudies()
    }
}


