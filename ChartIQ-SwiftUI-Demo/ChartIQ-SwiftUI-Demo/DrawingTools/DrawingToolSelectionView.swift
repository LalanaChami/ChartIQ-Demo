//
//  DrawingToolSelectionView.swift
//  ChartIQ-SwiftUI-Demo
//
//  Created by Lalana Thanthirigama on 2025-08-18.
//

import SwiftUI
import ChartIQ

struct DrawingToolSelectionView: View {
    @EnvironmentObject var studiesManager: StudiesManager
    @EnvironmentObject var drawingToolsManager: DrawingToolsManager
    @Environment(\.dismiss) var dismiss

    let drawingTools: [DrawingToolWrapper] = [
        DrawingToolWrapper(tool: .measure),
        DrawingToolWrapper(tool: .annotation),
        DrawingToolWrapper(tool: .arrow),
        DrawingToolWrapper(tool: .average),
        DrawingToolWrapper(tool: .callout),
        DrawingToolWrapper(tool: .channel),
        DrawingToolWrapper(tool: .check),
        DrawingToolWrapper(tool: .continuous),
        DrawingToolWrapper(tool: .cross),
        DrawingToolWrapper(tool: .crossline),
        DrawingToolWrapper(tool: .doodle),
        DrawingToolWrapper(tool: .elliottWave),
        DrawingToolWrapper(tool: .ellipse),
        DrawingToolWrapper(tool: .fibArc),
        DrawingToolWrapper(tool: .fibFan),
        DrawingToolWrapper(tool: .fibProjection),
        DrawingToolWrapper(tool: .fibRetracement),
        DrawingToolWrapper(tool: .fibTimeZone),
        DrawingToolWrapper(tool: .focus),
        DrawingToolWrapper(tool: .gannFan),
        DrawingToolWrapper(tool: .gartley),
        DrawingToolWrapper(tool: .heart),
        DrawingToolWrapper(tool: .horizontal),
        DrawingToolWrapper(tool: .line),
        DrawingToolWrapper(tool: .measurementLine),
        DrawingToolWrapper(tool: .pitchfork),
        DrawingToolWrapper(tool: .quadrantLines),
        DrawingToolWrapper(tool: .ray),
        DrawingToolWrapper(tool: .rectangle),
        DrawingToolWrapper(tool: .regression),
        DrawingToolWrapper(tool: .speedResistanceArc),
        DrawingToolWrapper(tool: .speedResistanceLine),
        DrawingToolWrapper(tool: .star),
        DrawingToolWrapper(tool: .timeCycle),
        DrawingToolWrapper(tool: .tironeLevels),
        DrawingToolWrapper(tool: .trendLine),
        DrawingToolWrapper(tool: .vertical),
        DrawingToolWrapper(tool: .volumeProfile)
    ]

    @State private var showSettings: Bool = false
    @State private var selectedToolForSettings: ChartIQDrawingTool? = nil

    var body: some View {
        NavigationView {
            List {  // Remove the parameters from List
                ForEach(drawingTools) { wrapper in
                    let tool = wrapper.tool
                    Button(action: {
                        drawingToolsManager.setDrawingTool(tool)
                        selectedToolForSettings = tool
                        showSettings = true
                    }) {
                        HStack {
                            if let image = tool.toolImage {
                                Image(uiImage: image)
                                    .resizable()
                                    .frame(width: 24, height: 24)
                            }
                            
                            Text(tool.stringValue.capitalized)
                            Spacer()
                            Image(systemName: "gearshape.fill")
                                .foregroundColor(.accentColor)
                        }
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .navigationTitle("Drawing Tools")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .background(
                NavigationLink(destination: DrawingToolSettingsView(selectedTool: selectedToolForSettings ?? .measure)
                                .environmentObject(drawingToolsManager),
                               isActive: $showSettings,
                               label: { EmptyView() })
            )
        }
    }
}

struct DrawingToolSelectionView_Previews: PreviewProvider {
    static var previews: some View {
        DrawingToolSelectionView()
            .environmentObject(StudiesManager(chartIQView: ChartIQView()))
    }
}

struct DrawingToolWrapper: Identifiable, Hashable {
    let id: UUID
    let tool: ChartIQDrawingTool
    
    init(tool: ChartIQDrawingTool) {
        self.id = UUID()
        self.tool = tool
    }
    
    static func == (lhs: DrawingToolWrapper, rhs: DrawingToolWrapper) -> Bool {
        return lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
