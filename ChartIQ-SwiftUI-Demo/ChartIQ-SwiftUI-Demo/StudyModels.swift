//
//  StudyModels.swift
//  ChartIQ-SwiftUI-Demo
//
//  Created by Lalana Thanthirigama on 2025-08-15.
//

import Foundation
import ChartIQ

// MARK: - StudyViewModelProtocol

protocol StudyViewModelProtocol: Identifiable, Equatable {
    var id: String { get }
    var name: String { get }
    var parameters: [String: Any] { get set }
    var outputs: [String: Any] { get set }
}

// MARK: - StudyViewModel

struct StudyViewModel: StudyViewModelProtocol {
    let id: String
    let name: String
    var parameters: [String: Any]
    var outputs: [String: Any]

    init(study: ChartIQStudy) {
        self.id = study.name // Using name as ID for simplicity
        self.name = study.name
        // Unwrapping optionals with nil-coalescing operator
        self.parameters = study.parameters ?? [:]
        self.outputs = study.outputs ?? [:]
    }
    
    // MARK: - Equatable Conformance
    static func == (lhs: StudyViewModel, rhs: StudyViewModel) -> Bool {
        // For simplicity, we'll compare only the 'id' for equality.
        // If a deeper comparison of parameters, outputs, fields, and colors is needed,
        // you would need to implement custom comparison logic for dictionaries with 'Any' values.
        // This often involves converting them to Data and comparing, or iterating through keys/values.
        lhs.id == rhs.id
    }
}

// MARK: - Study

struct Study: Identifiable, Equatable {
    let id: String
    let name: String
    // Add other properties as needed based on ChartIQStudy
}
