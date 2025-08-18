//
//  StudyDetailView.swift
//  ChartIQ-SwiftUI-Demo
//
//  Created by Lalana Thanthirigama on 2025-08-15.
//

import SwiftUI
import ChartIQ

struct StudyDetailView: View {
    @EnvironmentObject var studiesManager: StudiesManager
    @State var study: StudyViewModel

    var body: some View {
        Form {
            Section(header: Text("Parameters")) {
                ForEach(study.parameters.keys.sorted(), id: \.self) { key in
                    HStack {
                        Text(key)
                        Spacer()
                        TextField("Value", text: Binding(get: { String(describing: study.parameters[key] ?? "") }, set: { newValue in
                            study.parameters[key] = newValue
                        }))
                        .multilineTextAlignment(.trailing)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                    }
                }
            }
            
            Section(header: Text("Outputs")) {
                ForEach(study.outputs.keys.sorted(), id: \.self) { key in
                    HStack {
                        Text(key)
                        Spacer()
                        TextField("Value", text: Binding(get: { String(describing: study.outputs[key] ?? "") }, set: { newValue in
                            study.outputs[key] = newValue
                        }))
                        .multilineTextAlignment(.trailing)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                    }
                }
            }
        }
        .navigationTitle(study.name)
        .navigationBarTitleDisplayMode(.inline)
        .onDisappear {
            // When the view disappears, update the study in the manager
//            studiesManager.setStudy(study.study, parameters: study.parameters.mapValues { String(describing: $0) })
//            studiesManager.setStudy(study.study, outputs: study.outputs.mapValues { String(describing: $0) })
        }
    }
}


