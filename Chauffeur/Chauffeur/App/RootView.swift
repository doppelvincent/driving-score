//
//  RootView.swift
//  Chauffeur
//
//  Created by Vincent Vincent - JobRad on 04.12.26.
//

import SwiftUI
import SwiftData

struct RootView: View {
    let dependencies: AppDependencies

    var body: some View {
        DebugView(viewModel: DebugViewModel(motion: dependencies.motion))
    }
}

#Preview {
    RootView(dependencies: .live())
        .modelContainer(for: Trip.self, inMemory: true)
}
