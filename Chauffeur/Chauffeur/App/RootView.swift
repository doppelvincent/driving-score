//
//  RootView.swift
//  Chauffeur
//
//  Created by Vincent Vincent - JobRad on 04.12.26.
//

import SwiftUI
import SwiftData

struct RootView: View {

    var body: some View {
        
    }
}

#Preview {
    RootView()
        .modelContainer(for: Trip.self, inMemory: true)
}
