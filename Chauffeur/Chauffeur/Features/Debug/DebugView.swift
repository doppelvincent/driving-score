//
//  DebugView.swift
//  Chauffeur
//
//  Created by Vincent Vincent - JobRad on 04.12.26.
//

import SwiftUI

struct DebugView: View {
    @State private var viewModel: DebugViewModel

    init(viewModel: DebugViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                VStack {
                    LabeledContent("Status", value: viewModel.status)
                    LabeledContent("Rate", value: "\(Int(viewModel.sampleRate.rounded())) Hz")
                }

                Grid(alignment: .trailing, horizontalSpacing: 24, verticalSpacing: 12) {
                    GridRow {
                        Text("Axis").gridColumnAlignment(.leading)
                        Text("Now")
                        Text("Peak")
                    }
                    .foregroundStyle(.secondary)
                    Divider()
                    row("X", hint: "left / right", now: viewModel.latest?.x, peak: viewModel.peakX)
                    row("Y", hint: "bottom / top", now: viewModel.latest?.y, peak: viewModel.peakY)
                    row("Z", hint: "back / front", now: viewModel.latest?.z, peak: viewModel.peakZ)
                    Divider()
                    row("Total", hint: "any direction", now: viewModel.latest?.magnitude, peak: viewModel.peakTotal)
                }

                if let sample = viewModel.latest {
                    LabeledContent("Gravity") {
                        Text(String(format: "x %.2f  y %.2f  z %.2f",
                                    sample.gravityX, sample.gravityY, sample.gravityZ))
                    }
                }

                HStack(spacing: 16) {
                    Button(viewModel.isRunning ? "Stop" : "Start") { viewModel.toggleRunning() }
                        .buttonStyle(.borderedProminent)
                    Button("Reset peaks") { viewModel.resetPeaks() }
                        .buttonStyle(.bordered)
                }
            }
            .monospacedDigit()
            .padding()
        }
        // Restarts when isRunning changes, and cancels when the view disappears.
        .task(id: viewModel.isRunning) { await viewModel.start() }
    }

    private func row(_ axis: String, hint: String, now: Double?, peak: Double) -> some View {
        GridRow {
            VStack(alignment: .leading) {
                Text(axis).font(.headline)
                Text(hint).font(.caption).foregroundStyle(.secondary)
            }
            Text(now.map { String(format: "%+.2f G", $0) } ?? "–")
                .font(.title3)
                .foregroundStyle(now ?? 0 >= 0 ? Color.green : Color.red)
            Text(String(format: "%.2f G", peak))
                .font(.title3)
        }
    }
}

#Preview {
    DebugView(viewModel: DebugViewModel(motion: SimulatedMotionService()))
}
