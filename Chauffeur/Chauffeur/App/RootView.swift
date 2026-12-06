//
//  RootView.swift
//  Chauffeur
//
//  Created by Vincent Vincent - JobRad on 04.12.26.
//

import SwiftData
import SwiftUI

struct RootView: View {
    let dependencies: AppDependencies
    @AppStorage(SettingsKey.showDebugTab) private var showDebugTab = false

    var body: some View {
        TabView {
            Tab("Drive", systemImage: "car") {
                Text("Drive screen")  // later: DriveView
            }

            Tab("History", systemImage: "clock.arrow.circlepath") {
                HistoryView()
            }

            if showDebugTab {
                Tab("Debug", systemImage: "ladybug") {
                    DebugView(
                        viewModel: DebugViewModel(motion: dependencies.motion)
                    )
                }
            }
        }
    }
}

#Preview {
    RootView(dependencies: .live())
        .modelContainer(for: Trip.self, inMemory: true)
}
