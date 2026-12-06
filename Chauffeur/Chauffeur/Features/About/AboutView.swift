//
//  AboutView.swift
//  Chauffeur
//

import SwiftUI

struct AboutView: View {
    @Environment(\.dismiss) private var dismiss
    @AppStorage(SettingsKey.showDebugTab) private var showDebugTab = false

    private var versionText: String {
        let info = Bundle.main.infoDictionary
        let version = info?["CFBundleShortVersionString"] as? String ?? "?"
        let build = info?["CFBundleVersion"] as? String ?? "?"
        return "\(version) (\(build))"
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    LabeledContent("Version", value: versionText)
                        .contentShape(Rectangle())
                        // Hidden switch: seven quick taps show or hide the Debug tab.
                        .onTapGesture(count: 7) { showDebugTab.toggle() }
                        .sensoryFeedback(.success, trigger: showDebugTab)
                }

                Section("Privacy") {
                    Text("Your trips and sensor data stay on this iPhone.")
                    // Week 9: Link("Privacy Policy", destination: ...)
                }
            }
            .navigationTitle("About")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    AboutView()
}
