//
//  DrawingToolSettingsView.swift
//  ChartIQ-SwiftUI-Demo
//
//  Created by Lalana Thanthirigama on 2025-08-18.
//

import SwiftUI
import ChartIQ

struct DrawingToolSettingsView: View {
    @EnvironmentObject var drawingToolsManager: DrawingToolsManager
    @Environment(\.dismiss) var dismiss

    @State var selectedTool: ChartIQDrawingTool
    @State private var parameters: [String: Any] = [:]

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("General Settings")) {
                    // Example: Displaying current tool name
                    Text("Selected Tool: \(selectedTool.stringValue.capitalized)")
                }

                // This is a placeholder. Actual implementation will require parsing `parameters`
                // and creating dynamic UI elements based on the type of drawing tool and its properties.
                // For example, if `parameters` contains a "color" key, you'd show a ColorPicker.
                // If it contains a "lineWidth" key, you'd show a Stepper or Slider.
                Section(header: Text("Tool Parameters")) {
                    if parameters.isEmpty {
                        Text("No specific parameters for this tool.")
                    } else {
                        ForEach(parameters.sorted(by: { $0.key < $1.key }), id: \.key) {
                            key, value in
                            Text("\(key): \(String(describing: value))")
                        }
                    }
                }
            }
            .navigationTitle("\(selectedTool.stringValue.capitalized) Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Apply") {
                        // Apply changes back to ChartIQView
                        drawingToolsManager.setDrawingParameters(for: selectedTool, parameters: parameters)
                        dismiss()
                    }
                }
            }
            .onAppear {
                if let currentParams = drawingToolsManager.getDrawingParameters(for: selectedTool) {
                    self.parameters = currentParams
                }
            }
        }
    }
}

struct DrawingToolSettingsView_Previews: PreviewProvider {
    static var previews: some View {
        DrawingToolSettingsView(selectedTool: .arrow)
            .environmentObject(DrawingToolsManager(chartIQView: ChartIQView()))
    }
}
