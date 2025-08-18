//
//  StudiesView.swift
//  ChartIQ-SwiftUI-Demo
//
//  Created by Lalana Thanthirigama on 2025-08-15.
//

import SwiftUI
import ChartIQ

struct StudiesView: View {
    @EnvironmentObject var studiesManager: StudiesManager
    @State private var showingAddStudiesSheet = false

    var body: some View {
        NavigationView {
            List {
                ForEach(studiesManager.activeStudies) {
                    study in
                    NavigationLink(destination: StudyDetailView(study: study)) {
                        Text(study.name)
                    }
                }
                .onDelete(perform: removeStudy)
            }
            .navigationTitle("Studies")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    EditButton()
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Add") {
                        showingAddStudiesSheet.toggle()
                    }
                }
            }
            .sheet(isPresented: $showingAddStudiesSheet) {
                AllStudiesView()
                    .environmentObject(studiesManager)
            }
            .onAppear {
                studiesManager.reloadActiveStudies()
            }
        }
    }

    private func removeStudy(at offsets: IndexSet) {
        for index in offsets {
            let study = studiesManager.activeStudies[index]
//            studiesManager.removeStudy(study.study) // Corrected: Pass the ChartIQStudy object
        }
    }
}

struct StudiesView_Previews: PreviewProvider {
    static var previews: some View {
        // This preview will not work correctly without a ChartIQView instance
        // and a properly initialized StudiesManager.
        // It's mainly for UI layout preview.
        StudiesView()
            .environmentObject(StudiesManager(chartIQView: ChartIQView()))
    }
}


