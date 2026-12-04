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

    var body: some View {
        TabView {
            Tab("Drive", systemImage: "car") {
                Text("Drive screen")  // later: DriveView
            }

            Tab("History", systemImage: "clock.arrow.circlepath") {
                Text("Drive screen")  // later: HistoryView
            }

            #if DEBUG
                Tab("Debug", systemImage: "ladybug") {
                    DebugView(
                        viewModel: DebugViewModel(motion: dependencies.motion)
                    )
                }
            #endif
        }
    }
}

#Preview {
    RootView(dependencies: .live())
        .modelContainer(for: Trip.self, inMemory: true)
}
