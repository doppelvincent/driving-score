//
//  HistoryView.swift
//  Chauffeur
//

import SwiftUI

struct HistoryView: View {
    @State private var isShowingAbout = false

    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "No drives yet",
                systemImage: "road.lanes",
                description: Text("Your finished drives will appear here.")
            )
            .navigationTitle("History")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("About", systemImage: "info.circle") { isShowingAbout = true }
                }
            }
            .sheet(isPresented: $isShowingAbout) { AboutView() }
        }
    }
}

#Preview {
    HistoryView()
}
