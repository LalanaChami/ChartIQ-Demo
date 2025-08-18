//
//  AllStudiesView.swift
//  ChartIQ-SwiftUI-Demo
//
//  Created by Lalana Thanthirigama on 2025-08-15.
//

import SwiftUI
import ChartIQ

struct AllStudiesView: View {
    @EnvironmentObject var studiesManager: StudiesManager
    @Environment(\.dismiss) var dismiss

    @State private var searchText = ""

    var filteredStudies: [ChartIQStudy] {
        if searchText.isEmpty {
            print(studiesManager.allAvailableStudies.map { $0.shortName })
            return studiesManager.allAvailableStudies
        } else {
            return studiesManager.allAvailableStudies.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
        }
    }

    var body: some View {
        NavigationView {
            List {
                ForEach(filteredStudies, id: \.fullName) {
                    study in
                    Button(action: {
                        studiesManager.addStudy(study) { success in
                            if success {
                                dismiss()
                            } else {
                                // Handle error adding study
                                print("Error adding study: \(study.fullName)")
                            }
                        }
                    }) {
                        VStack {
                            Text(study.shortName)
                                .font(.headline)
                                .multilineTextAlignment(.leading)
                                .padding(0)
                                .frame(width: 300, alignment: .leading)
                            
                            Text(study.fullName)
                                .font(.caption)
                                .multilineTextAlignment(.leading)                       .padding(0)
                                .frame(width: 300, alignment: .leading)
                            
                        }
                        .frame(width: 300, alignment: .leading)
                        
                    }
                }
            }
            .navigationTitle("All Studies")
            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $searchText)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .onAppear {
                studiesManager.fetchAllAvailableStudies()
            }
        }
    }
}

struct AllStudiesView_Previews: PreviewProvider {
    static var previews: some View {
        AllStudiesView()
            .environmentObject(StudiesManager(chartIQView: ChartIQView()))
    }
}
